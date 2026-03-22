import Foundation
import Combine
import LocalAuthentication

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var isUnlocked = false
    @Published var isAuthenticating = false
    @Published var authErrorMessage: String?
    @Published var lastInteractionDate = Date()
    @Published var autoLockSeconds: Int = 60

    private var autoLockTask: Task<Void, Never>?

    var biometricsAvailable: Bool {
        let context = LAContext()
        var error: NSError?
        return context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error)
    }

    var isRunningInSimulator: Bool {
        #if targetEnvironment(simulator)
        true
        #else
        false
        #endif
    }

    func configureAutoLock(seconds: Int) {
        autoLockSeconds = seconds
        restartAutoLockTimer()
    }

    func unlockWithBiometrics() async {
        await unlock(using: .deviceOwnerAuthenticationWithBiometrics, reason: "Deverrouiller votre coffre Legacy Vault")
    }

    func unlockWithCode() async {
        #if targetEnvironment(simulator)
        authErrorMessage = nil
        isUnlocked = true
        registerInteraction()
        restartAutoLockTimer()
        #else
        await unlock(using: .deviceOwnerAuthentication, reason: "Deverrouiller votre coffre Legacy Vault")
        #endif
    }

    func lock() {
        isUnlocked = false
    }

    func registerInteraction() {
        lastInteractionDate = Date()
    }

    func startAutoLockTimer() {
        restartAutoLockTimer()
    }

    func stopAutoLockTimer() {
        autoLockTask?.cancel()
        autoLockTask = nil
    }

    private func unlock(using policy: LAPolicy, reason: String) async {
        isAuthenticating = true
        authErrorMessage = nil

        let context = LAContext()
        context.localizedCancelTitle = "Annuler"

        var error: NSError?
        guard context.canEvaluatePolicy(policy, error: &error) else {
            isAuthenticating = false
            authErrorMessage = error?.localizedDescription ?? "Authentification indisponible."
            return
        }

        do {
            let success = try await evaluate(context: context, policy: policy, reason: reason)
            isAuthenticating = false

            if success {
                isUnlocked = true
                registerInteraction()
                restartAutoLockTimer()
            } else {
                authErrorMessage = "Authentification refusee."
            }
        } catch {
            isAuthenticating = false
            authErrorMessage = error.localizedDescription
        }
    }

    private func evaluate(context: LAContext, policy: LAPolicy, reason: String) async throws -> Bool {
        try await withCheckedThrowingContinuation { continuation in
            context.evaluatePolicy(policy, localizedReason: reason) { success, error in
                if let error {
                    continuation.resume(throwing: error)
                } else {
                    continuation.resume(returning: success)
                }
            }
        }
    }

    private func restartAutoLockTimer() {
        autoLockTask?.cancel()

        autoLockTask = Task { [weak self] in
            guard let self else { return }

            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                guard !Task.isCancelled else { return }

                let elapsed = Date().timeIntervalSince(self.lastInteractionDate)
                if self.isUnlocked && elapsed >= Double(self.autoLockSeconds) {
                    self.lock()
                }
            }
        }
    }
}

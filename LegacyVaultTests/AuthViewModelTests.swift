import XCTest
@testable import LegacyVault

final class AuthViewModelTests: XCTestCase {
    #if targetEnvironment(simulator)
    @MainActor
    func testUnlockWithCodeBypassesPasscodeOnSimulator() async {
        let viewModel = AuthViewModel()

        XCTAssertFalse(viewModel.isUnlocked)

        await viewModel.unlockWithCode()

        XCTAssertTrue(viewModel.isUnlocked)
        viewModel.stopAutoLockTimer()
    }
    #endif
}

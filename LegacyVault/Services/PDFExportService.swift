import Foundation
import UIKit

enum PDFExportServiceError: Error, LocalizedError {
    case writeFailed

    var errorDescription: String? {
        switch self {
        case .writeFailed:
            return "Impossible d'ecrire le PDF."
        }
    }
}

struct PDFExportService {
    func exportPlanPDF(vaultName: String, entries: [VaultEntry], includeSensitiveEntries: Bool = false) throws -> URL {
        let shareableEntries = includeSensitiveEntries ? entries : entries.filter { !$0.isSensitive }

        let tempURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("LegacyVault-Plan.pdf")

        let format = UIGraphicsPDFRendererFormat()
        format.documentInfo = [
            kCGPDFContextTitle as String: "\(vaultName) - Plan d'action",
            kCGPDFContextAuthor as String: "Legacy Vault"
        ]

        let pageRect = CGRect(x: 0, y: 0, width: 595, height: 842)
        let renderer = UIGraphicsPDFRenderer(bounds: pageRect, format: format)

        let data = renderer.pdfData { context in
            var y: CGFloat = 44

            func beginNewPage() {
                context.beginPage()
                y = 44
            }

            func draw(_ text: String, font: UIFont, at point: CGPoint) {
                let attrs: [NSAttributedString.Key: Any] = [.font: font]
                text.draw(at: point, withAttributes: attrs)
            }

            func newPageIfNeeded(_ neededHeight: CGFloat) {
                if y + neededHeight > pageRect.height - 48 {
                    beginNewPage()
                }
            }

            beginNewPage()

            draw("Legacy Vault", font: .boldSystemFont(ofSize: 22), at: CGPoint(x: 40, y: y))
            y += 28
            draw("Plan d'action local", font: .systemFont(ofSize: 14), at: CGPoint(x: 40, y: y))
            y += 18
            draw("Généré le \(formattedDate(Date()))", font: .systemFont(ofSize: 12), at: CGPoint(x: 40, y: y))
            y += 28
            draw(
                includeSensitiveEntries ? "Résumé complet incluant les données sensibles." : "Résumé non sensible uniquement.",
                font: .systemFont(ofSize: 12),
                at: CGPoint(x: 40, y: y)
            )
            y += 24

            if shareableEntries.isEmpty {
                draw(
                    includeSensitiveEntries ? "Aucune entree a exporter." : "Aucune entree non sensible a exporter.",
                    font: .systemFont(ofSize: 14),
                    at: CGPoint(x: 40, y: y)
                )
                return
            }

            for entry in shareableEntries {
                newPageIfNeeded(128)
                draw(entry.category.rawValue, font: .boldSystemFont(ofSize: 16), at: CGPoint(x: 40, y: y))
                y += 20
                draw(entry.displayTitle, font: .systemFont(ofSize: 14), at: CGPoint(x: 40, y: y))
                y += 18

                let paragraph = NSMutableParagraphStyle()
                paragraph.lineBreakMode = .byWordWrapping

                let attrs: [NSAttributedString.Key: Any] = [
                    .font: UIFont.systemFont(ofSize: 12),
                    .paragraphStyle: paragraph
                ]

                let rect = CGRect(x: 40, y: y, width: pageRect.width - 80, height: 72)
                entry.content.draw(in: rect, withAttributes: attrs)
                y += 82

                draw("Mise a jour : \(formattedDate(entry.updatedAt))", font: .italicSystemFont(ofSize: 11), at: CGPoint(x: 40, y: y))
                y += 22
            }
        }

        do {
            try data.write(to: tempURL, options: .atomic)
            return tempURL
        } catch {
            throw PDFExportServiceError.writeFailed
        }
    }

    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "fr_FR")
        return formatter.string(from: date)
    }
}

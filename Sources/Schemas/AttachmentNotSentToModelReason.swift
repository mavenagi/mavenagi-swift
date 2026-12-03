import Foundation

/// Why an attachment was not sent to the model.
/// 
/// * `UNSUPPORTED_TYPE`: The model only reads images and PDFs. The attachment is still stored and can be downloaded.
/// * `TOO_LARGE`: The attachment is larger than the LLM's size limit.
public enum AttachmentNotSentToModelReason: String, Codable, Hashable, CaseIterable, Sendable {
    case unsupportedType = "UNSUPPORTED_TYPE"
    case tooLarge = "TOO_LARGE"
}
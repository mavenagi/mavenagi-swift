import Foundation

/// Why an attachment was not sent to the model.
/// 
/// * `UNSUPPORTED_TYPE`: The model only reads images and PDFs. The attachment is still stored and can be downloaded.
/// * `TOO_LARGE`: The attachment is larger than the LLM's size limit.
/// * `TOTAL_SIZE_EXCEEDED`: The attachment is within the size limit, but the message's attachments together are larger than the LLM accepts in one request, so this one was left out. Send fewer attachments at once.
public enum AttachmentNotSentToModelReason: String, Codable, Hashable, CaseIterable, Sendable {
    case unsupportedType = "UNSUPPORTED_TYPE"
    case tooLarge = "TOO_LARGE"
    case totalSizeExceeded = "TOTAL_SIZE_EXCEEDED"
}
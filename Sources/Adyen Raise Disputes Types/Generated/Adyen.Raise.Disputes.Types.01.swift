import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Raise.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeAttachment: Hashable, Sendable, JSON.Coded {
        @Named("attachmentType")
        public var attachmentType: Adyen.Raise.Disputes.DisputeAttachment.AttachmentType
        public var content: String
        @Named("fileName")
        public var fileName: String
        public var id: String?

        public init(attachmentType: Adyen.Raise.Disputes.DisputeAttachment.AttachmentType, content: String, fileName: String, id: String? = nil) {
            self.attachmentType = attachmentType
            self.content = content
            self.fileName = fileName
            self.id = id
        }
    }
}

extension Adyen.Raise.Disputes.DisputeAttachment.AttachmentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "receipt": .receipt
            case "correspondence": .correspondence
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .receipt: "receipt"
        case .correspondence: "correspondence"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.DisputeAttachment {
    public enum AttachmentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case receipt
        case correspondence
        case other
        case otherValue(String)
    }
}

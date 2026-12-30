import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Raise.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("attachmentId")
        public var attachmentId: String?

        public init(attachmentId: String? = nil) {
            self.attachmentId = attachmentId
        }
    }
}

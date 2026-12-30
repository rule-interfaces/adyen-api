import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Document.Collector {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentUploadResponse: Hashable, Sendable, JSON.Coded {
        public var context: String?
        @Named("fileName")
        public var fileName: String?
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("pspReference")
        public var pspReference: String?

        public init(context: String? = nil, fileName: String? = nil, merchantAccount: String? = nil, pspReference: String? = nil) {
            self.context = context
            self.fileName = fileName
            self.merchantAccount = merchantAccount
            self.pspReference = pspReference
        }
    }
}

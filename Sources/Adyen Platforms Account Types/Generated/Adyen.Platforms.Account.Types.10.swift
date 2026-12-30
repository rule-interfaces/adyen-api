import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetUploadedDocumentsResponse: Hashable, Sendable, JSON.Coded {
        @Named("documentDetails")
        public var documentDetails: [Adyen.Platforms.Account.DocumentDetail]?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Account.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(
            documentDetails: [Adyen.Platforms.Account.DocumentDetail]? = nil,
            invalidFields: [Adyen.Platforms.Account.ErrorFieldType]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil
        ) {
            self.documentDetails = documentDetails
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}

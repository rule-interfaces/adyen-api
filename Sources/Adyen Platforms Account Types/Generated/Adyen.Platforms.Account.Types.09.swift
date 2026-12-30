import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTaxFormResponse: Hashable, Sendable, JSON.Coded {
        public var content: IETF.RFC.`4648`.Base64.Bytes?
        @Named("contentType")
        public var contentType: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Account.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(
            content: IETF.RFC.`4648`.Base64.Bytes? = nil,
            contentType: String? = nil,
            invalidFields: [Adyen.Platforms.Account.ErrorFieldType]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil
        ) {
            self.content = content
            self.contentType = contentType
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}

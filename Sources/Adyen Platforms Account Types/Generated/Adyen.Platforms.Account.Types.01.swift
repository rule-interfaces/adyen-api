import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenericResponse: Hashable, Sendable, JSON.Coded {
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Account.ErrorFieldType]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(invalidFields: [Adyen.Platforms.Account.ErrorFieldType]? = nil, pspReference: String? = nil, resultCode: String? = nil) {
            self.invalidFields = invalidFields
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}

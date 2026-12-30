import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Onboarding {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorFieldType: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: Int32?
        @Named("errorDescription")
        public var errorDescription: String?
        @Named("fieldType")
        public var fieldType: Adyen.Platforms.Onboarding.FieldType?

        public init(errorCode: Int32? = nil, errorDescription: String? = nil, fieldType: Adyen.Platforms.Onboarding.FieldType? = nil) {
            self.errorCode = errorCode
            self.errorDescription = errorDescription
            self.fieldType = fieldType
        }
    }
}

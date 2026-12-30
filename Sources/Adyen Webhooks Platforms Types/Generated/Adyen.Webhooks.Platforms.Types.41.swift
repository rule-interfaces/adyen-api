import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorFieldType: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: Int32?
        @Named("errorDescription")
        public var errorDescription: String?
        @Named("fieldType")
        public var fieldType: Adyen.Webhooks.Platforms.FieldType?

        public init(errorCode: Int32? = nil, errorDescription: String? = nil, fieldType: Adyen.Webhooks.Platforms.FieldType? = nil) {
            self.errorCode = errorCode
            self.errorDescription = errorDescription
            self.fieldType = fieldType
        }
    }
}

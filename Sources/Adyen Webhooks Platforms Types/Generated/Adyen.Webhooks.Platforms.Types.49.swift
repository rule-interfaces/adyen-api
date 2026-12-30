import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationStatus: Hashable, Sendable, JSON.Coded {
        public var message: Adyen.Webhooks.Platforms.Message?
        @Named("statusCode")
        public var statusCode: String?

        public init(message: Adyen.Webhooks.Platforms.Message? = nil, statusCode: String? = nil) {
            self.message = message
            self.statusCode = statusCode
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationErrorContainer: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: String?
        public var message: String?

        public init(errorCode: String? = nil, message: String? = nil) {
            self.errorCode = errorCode
            self.message = message
        }
    }
}

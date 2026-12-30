import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExchangeMessage: Hashable, Sendable, JSON.Coded {
        @Named("messageCode")
        public var messageCode: String?
        @Named("messageDescription")
        public var messageDescription: String?

        public init(messageCode: String? = nil, messageDescription: String? = nil) {
            self.messageCode = messageCode
            self.messageDescription = messageDescription
        }
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Tokenization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenizationAlreadyExistingDetailsNotificationRequest: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var data: Adyen.Webhooks.Tokenization.RecurringTokenStoreOperation
        public var environment: Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest.Environment
        @Named("eventId")
        public var eventId: String
        public let type: Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest.TypeValue
        public var version: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: Adyen.Webhooks.Tokenization.RecurringTokenStoreOperation,
            environment: Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest.Environment,
            eventId: String,
            version: String? = nil
        ) {
            self.createdAt = createdAt
            self.data = data
            self.environment = environment
            self.eventId = eventId
            self.version = version
            self.type = .recurringTokenAlreadyExisting
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            data: Adyen.Webhooks.Tokenization.RecurringTokenStoreOperation,
            environment: Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest.Environment,
            eventId: String,
            type: Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest.TypeValue,
            version: String?
        ) {
            self.createdAt = createdAt
            self.data = data
            self.environment = environment
            self.eventId = eventId
            self.type = type
            self.version = version
        }
    }
}

extension Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "test": .test
            case "live": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .test: "test"
        case .live: "live"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case test
        case live
        case other(String)
    }
}

extension Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recurringTokenAlreadyExisting = "recurring.token.alreadyExisting"
    }
}

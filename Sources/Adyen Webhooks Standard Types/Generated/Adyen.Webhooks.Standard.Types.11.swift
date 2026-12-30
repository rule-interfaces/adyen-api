public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Standard {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectDebitNoticeOfChangeNotificationRequest: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest.TypeValue
        public var data: Adyen.Webhooks.Standard.DirectDebitNotificationOfChangeNotificationRequestData?
        public var environment: Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest.Environment?
        public var version: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest.TypeValue,
            data: Adyen.Webhooks.Standard.DirectDebitNotificationOfChangeNotificationRequestData? = nil,
            environment: Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest.Environment? = nil,
            version: String? = nil
        ) {
            self.createdAt = createdAt
            self.type = type
            self.data = data
            self.environment = environment
            self.version = version
        }
    }
}

extension Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "live": .live
            case "test": .test
            case "beta": .beta
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .live: "live"
        case .test: "test"
        case .beta: "beta"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ach.notificationOfChange": .achNotificationOfChange
            case "eft.notificationOfChange": .eftNotificationOfChange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .achNotificationOfChange: "ach.notificationOfChange"
        case .eftNotificationOfChange: "eft.notificationOfChange"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case live
        case test
        case beta
        case other(String)
    }
}

extension Adyen.Webhooks.Standard.DirectDebitNoticeOfChangeNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case achNotificationOfChange
        case eftNotificationOfChange
        case other(String)
    }
}

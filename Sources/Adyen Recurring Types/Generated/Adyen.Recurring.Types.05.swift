public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecurringContract: Hashable, Sendable, JSON.Coded {
        public var contract: Adyen.Recurring.RecurringContract.Contract?
        @Named("recurringDetailName")
        public var recurringDetailName: String?
        @Named("recurringExpiry")
        public var recurringExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("recurringFrequency")
        public var recurringFrequency: String?
        @Named("tokenService")
        public var tokenService: Adyen.Recurring.RecurringContract.TokenService?

        public init(
            contract: Adyen.Recurring.RecurringContract.Contract? = nil,
            recurringDetailName: String? = nil,
            recurringExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recurringFrequency: String? = nil,
            tokenService: Adyen.Recurring.RecurringContract.TokenService? = nil
        ) {
            self.contract = contract
            self.recurringDetailName = recurringDetailName
            self.recurringExpiry = recurringExpiry
            self.recurringFrequency = recurringFrequency
            self.tokenService = tokenService
        }
    }
}

extension Adyen.Recurring.RecurringContract.Contract {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONECLICK": .oneclick
            case "ONECLICK,RECURRING": .oneclickRecurring
            case "RECURRING": .recurring
            case "PAYOUT": .payout
            case "EXTERNAL": .external
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneclick: "ONECLICK"
        case .oneclickRecurring: "ONECLICK,RECURRING"
        case .recurring: "RECURRING"
        case .payout: "PAYOUT"
        case .external: "EXTERNAL"
        case .other(let value): value
        }
    }
}

extension Adyen.Recurring.RecurringContract.TokenService {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISATOKENSERVICE": .visatokenservice
            case "MCTOKENSERVICE": .mctokenservice
            case "AMEXTOKENSERVICE": .amextokenservice
            case "TOKEN_SHARING": .tokenSharing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visatokenservice: "VISATOKENSERVICE"
        case .mctokenservice: "MCTOKENSERVICE"
        case .amextokenservice: "AMEXTOKENSERVICE"
        case .tokenSharing: "TOKEN_SHARING"
        case .other(let value): value
        }
    }
}

extension Adyen.Recurring.RecurringContract {
    public enum Contract: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneclick
        case oneclickRecurring
        case recurring
        case payout
        case external
        case other(String)
    }
}

extension Adyen.Recurring.RecurringContract {
    public enum TokenService: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visatokenservice
        case mctokenservice
        case amextokenservice
        case tokenSharing
        case other(String)
    }
}

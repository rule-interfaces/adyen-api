public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferLimit: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Configuration.Amount
        public var id: String
        @Named("limitStatus")
        public var limitStatus: Adyen.Configuration.TransferLimit.LimitStatus
        public var scope: Adyen.Configuration.TransferLimit.Scope
        @Named("startsAt")
        public var startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("transferType")
        public var transferType: Adyen.Configuration.TransferLimit.TransferType
        @Named("endsAt")
        public var endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reference: String?
        @Named("scaInformation")
        public var scaInformation: Adyen.Configuration.ScaInformation?

        public init(
            amount: Adyen.Configuration.Amount,
            id: String,
            limitStatus: Adyen.Configuration.TransferLimit.LimitStatus,
            scope: Adyen.Configuration.TransferLimit.Scope,
            startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            transferType: Adyen.Configuration.TransferLimit.TransferType,
            endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reference: String? = nil,
            scaInformation: Adyen.Configuration.ScaInformation? = nil
        ) {
            self.amount = amount
            self.id = id
            self.limitStatus = limitStatus
            self.scope = scope
            self.startsAt = startsAt
            self.transferType = transferType
            self.endsAt = endsAt
            self.reference = reference
            self.scaInformation = scaInformation
        }
    }
}

extension Adyen.Configuration.TransferLimit.LimitStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pendingSCA": .pendingSca
            case "scheduled": .scheduled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pendingSca: "pendingSCA"
        case .scheduled: "scheduled"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransferLimit.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "perDay": .perDay
            case "perTransaction": .perTransaction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perDay: "perDay"
        case .perTransaction: "perTransaction"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransferLimit.TransferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "instant": .instant
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instant: "instant"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TransferLimit {
    public enum LimitStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pendingSca
        case scheduled
        case other(String)
    }
}

extension Adyen.Configuration.TransferLimit {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perDay
        case perTransaction
        case other(String)
    }
}

extension Adyen.Configuration.TransferLimit {
    public enum TransferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case all
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutSettings: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("transferInstrumentId")
        public var transferInstrumentId: String
        public var allowed: Bool?
        public var enabled: Bool?
        @Named("enabledFromDate")
        public var enabledFromDate: String?
        public var priority: Adyen.Management.PayoutSettings.Priority?
        @Named("verificationStatus")
        public var verificationStatus: Adyen.Management.PayoutSettings.VerificationStatus?

        public init(
            id: String,
            transferInstrumentId: String,
            allowed: Bool? = nil,
            enabled: Bool? = nil,
            enabledFromDate: String? = nil,
            priority: Adyen.Management.PayoutSettings.Priority? = nil,
            verificationStatus: Adyen.Management.PayoutSettings.VerificationStatus? = nil
        ) {
            self.id = id
            self.transferInstrumentId = transferInstrumentId
            self.allowed = allowed
            self.enabled = enabled
            self.enabledFromDate = enabledFromDate
            self.priority = priority
            self.verificationStatus = verificationStatus
        }
    }
}

extension Adyen.Management.PayoutSettings.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first": .first
            case "normal": .normal
            case "urgent": .urgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .first: "first"
        case .normal: "normal"
        case .urgent: "urgent"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.PayoutSettings.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid": .invalid
            case "pending": .pending
            case "rejected": .rejected
            case "valid": .valid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalid: "invalid"
        case .pending: "pending"
        case .rejected: "rejected"
        case .valid: "valid"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.PayoutSettings {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case first
        case normal
        case urgent
        case other(String)
    }
}

extension Adyen.Management.PayoutSettings {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalid
        case pending
        case rejected
        case valid
        case other(String)
    }
}

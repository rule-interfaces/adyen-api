import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderCapability: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool?
        @Named("allowedLevel")
        public var allowedLevel: Adyen.Webhooks.Configuration.AccountHolderCapability.AllowedLevel?
        @Named("allowedSettings")
        public var allowedSettings: Adyen.Webhooks.Configuration.CapabilitySettings?
        public var enabled: Bool?
        public var problems: [Adyen.Webhooks.Configuration.CapabilityProblem]?
        public var requested: Bool?
        @Named("requestedLevel")
        public var requestedLevel: Adyen.Webhooks.Configuration.AccountHolderCapability.RequestedLevel?
        @Named("requestedSettings")
        public var requestedSettings: Adyen.Webhooks.Configuration.CapabilitySettings?
        @Named("transferInstruments")
        public var transferInstruments: [Adyen.Webhooks.Configuration.AccountSupportingEntityCapability]?
        @Named("verificationStatus")
        public var verificationStatus: Adyen.Webhooks.Configuration.AccountHolderCapability.VerificationStatus?

        public init(
            allowed: Bool? = nil,
            allowedLevel: Adyen.Webhooks.Configuration.AccountHolderCapability.AllowedLevel? = nil,
            allowedSettings: Adyen.Webhooks.Configuration.CapabilitySettings? = nil,
            enabled: Bool? = nil,
            problems: [Adyen.Webhooks.Configuration.CapabilityProblem]? = nil,
            requested: Bool? = nil,
            requestedLevel: Adyen.Webhooks.Configuration.AccountHolderCapability.RequestedLevel? = nil,
            requestedSettings: Adyen.Webhooks.Configuration.CapabilitySettings? = nil,
            transferInstruments: [Adyen.Webhooks.Configuration.AccountSupportingEntityCapability]? = nil,
            verificationStatus: Adyen.Webhooks.Configuration.AccountHolderCapability.VerificationStatus? = nil
        ) {
            self.allowed = allowed
            self.allowedLevel = allowedLevel
            self.allowedSettings = allowedSettings
            self.enabled = enabled
            self.problems = problems
            self.requested = requested
            self.requestedLevel = requestedLevel
            self.requestedSettings = requestedSettings
            self.transferInstruments = transferInstruments
            self.verificationStatus = verificationStatus
        }
    }
}

extension Adyen.Webhooks.Configuration.AccountHolderCapability.AllowedLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            case "medium": .medium
            case "notApplicable": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .medium: "medium"
        case .notApplicable: "notApplicable"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.AccountHolderCapability.RequestedLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            case "medium": .medium
            case "notApplicable": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .medium: "medium"
        case .notApplicable: "notApplicable"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.AccountHolderCapability.VerificationStatus {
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

extension Adyen.Webhooks.Configuration.AccountHolderCapability {
    public enum AllowedLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case notApplicable
        case other(String)
    }
}

extension Adyen.Webhooks.Configuration.AccountHolderCapability {
    public enum RequestedLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case notApplicable
        case other(String)
    }
}

extension Adyen.Webhooks.Configuration.AccountHolderCapability {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalid
        case pending
        case rejected
        case valid
        case other(String)
    }
}

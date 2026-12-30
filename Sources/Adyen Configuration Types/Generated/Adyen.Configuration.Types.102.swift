import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSupportingEntityCapability: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool?
        @Named("allowedLevel")
        public var allowedLevel: Adyen.Configuration.AccountSupportingEntityCapability.AllowedLevel?
        public var enabled: Bool?
        public var id: String?
        public var requested: Bool?
        @Named("requestedLevel")
        public var requestedLevel: Adyen.Configuration.AccountSupportingEntityCapability.RequestedLevel?
        @Named("verificationStatus")
        public var verificationStatus: Adyen.Configuration.AccountSupportingEntityCapability.VerificationStatus?

        public init(
            allowed: Bool? = nil,
            allowedLevel: Adyen.Configuration.AccountSupportingEntityCapability.AllowedLevel? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            requested: Bool? = nil,
            requestedLevel: Adyen.Configuration.AccountSupportingEntityCapability.RequestedLevel? = nil,
            verificationStatus: Adyen.Configuration.AccountSupportingEntityCapability.VerificationStatus? = nil
        ) {
            self.allowed = allowed
            self.allowedLevel = allowedLevel
            self.enabled = enabled
            self.id = id
            self.requested = requested
            self.requestedLevel = requestedLevel
            self.verificationStatus = verificationStatus
        }
    }
}

extension Adyen.Configuration.AccountSupportingEntityCapability.AllowedLevel {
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

extension Adyen.Configuration.AccountSupportingEntityCapability.RequestedLevel {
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

extension Adyen.Configuration.AccountSupportingEntityCapability.VerificationStatus {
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

extension Adyen.Configuration.AccountSupportingEntityCapability {
    public enum AllowedLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case notApplicable
        case other(String)
    }
}

extension Adyen.Configuration.AccountSupportingEntityCapability {
    public enum RequestedLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case notApplicable
        case other(String)
    }
}

extension Adyen.Configuration.AccountSupportingEntityCapability {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalid
        case pending
        case rejected
        case valid
        case other(String)
    }
}

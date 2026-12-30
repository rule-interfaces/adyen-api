import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityCapability: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool?
        @Named("allowedLevel")
        public var allowedLevel: Adyen.Legal.Entity.LegalEntityCapability.AllowedLevel?
        @Named("allowedSettings")
        public var allowedSettings: Adyen.Legal.Entity.CapabilitySettings?
        public var requested: Bool?
        @Named("requestedLevel")
        public var requestedLevel: Adyen.Legal.Entity.LegalEntityCapability.RequestedLevel?
        @Named("requestedSettings")
        public var requestedSettings: Adyen.Legal.Entity.CapabilitySettings?
        @Named("transferInstruments")
        public var transferInstruments: [Adyen.Legal.Entity.SupportingEntityCapability]?
        @Named("verificationStatus")
        public var verificationStatus: String?

        public init(
            allowed: Bool? = nil,
            allowedLevel: Adyen.Legal.Entity.LegalEntityCapability.AllowedLevel? = nil,
            allowedSettings: Adyen.Legal.Entity.CapabilitySettings? = nil,
            requested: Bool? = nil,
            requestedLevel: Adyen.Legal.Entity.LegalEntityCapability.RequestedLevel? = nil,
            requestedSettings: Adyen.Legal.Entity.CapabilitySettings? = nil,
            transferInstruments: [Adyen.Legal.Entity.SupportingEntityCapability]? = nil,
            verificationStatus: String? = nil
        ) {
            self.allowed = allowed
            self.allowedLevel = allowedLevel
            self.allowedSettings = allowedSettings
            self.requested = requested
            self.requestedLevel = requestedLevel
            self.requestedSettings = requestedSettings
            self.transferInstruments = transferInstruments
            self.verificationStatus = verificationStatus
        }
    }
}

extension Adyen.Legal.Entity.LegalEntityCapability.AllowedLevel {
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

extension Adyen.Legal.Entity.LegalEntityCapability.RequestedLevel {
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

extension Adyen.Legal.Entity.LegalEntityCapability {
    public enum AllowedLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case notApplicable
        case other(String)
    }
}

extension Adyen.Legal.Entity.LegalEntityCapability {
    public enum RequestedLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case medium
        case notApplicable
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScaInformation: Hashable, Sendable, JSON.Coded {
        public var exemption: Adyen.Configuration.CreateScaInformation.Exemption?
        @Named("scaOnApproval")
        public var scaOnApproval: Bool?

        public init(exemption: Adyen.Configuration.CreateScaInformation.Exemption? = nil, scaOnApproval: Bool? = nil) {
            self.exemption = exemption
            self.scaOnApproval = scaOnApproval
        }
    }
}

extension Adyen.Configuration.CreateScaInformation.Exemption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "setByPlatform": .setByPlatform
            case "initialLimit": .initialLimit
            case "lowerLimit": .lowerLimit
            case "notRegulated": .notRegulated
            case "alreadyPerformed": .alreadyPerformed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .setByPlatform: "setByPlatform"
        case .initialLimit: "initialLimit"
        case .lowerLimit: "lowerLimit"
        case .notRegulated: "notRegulated"
        case .alreadyPerformed: "alreadyPerformed"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.CreateScaInformation {
    public enum Exemption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case setByPlatform
        case initialLimit
        case lowerLimit
        case notRegulated
        case alreadyPerformed
        case other(String)
    }
}

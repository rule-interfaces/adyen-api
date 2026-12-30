public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaInformation: Hashable, Sendable, JSON.Coded {
        public var status: Adyen.Configuration.ScaInformation.Status
        public var exemption: Adyen.Configuration.ScaInformation.Exemption?

        public init(status: Adyen.Configuration.ScaInformation.Status, exemption: Adyen.Configuration.ScaInformation.Exemption? = nil) {
            self.status = status
            self.exemption = exemption
        }
    }
}

extension Adyen.Configuration.ScaInformation.Exemption {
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

extension Adyen.Configuration.ScaInformation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notPerformed": .notPerformed
            case "pending": .pending
            case "performed": .performed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notPerformed: "notPerformed"
        case .pending: "pending"
        case .performed: "performed"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.ScaInformation {
    public enum Exemption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case setByPlatform
        case initialLimit
        case lowerLimit
        case notRegulated
        case alreadyPerformed
        case other(String)
    }
}

extension Adyen.Configuration.ScaInformation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notPerformed
        case pending
        case performed
        case other(String)
    }
}

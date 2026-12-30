public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetUpdate: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Adyen.Configuration.TargetUpdate.TypeValue?

        public init(id: String? = nil, type: Adyen.Configuration.TargetUpdate.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Adyen.Configuration.TargetUpdate.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balanceAccount": .balanceAccount
            case "accountHolder": .accountHolder
            case "balancePlatform": .balancePlatform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balanceAccount: "balanceAccount"
        case .accountHolder: "accountHolder"
        case .balancePlatform: "balancePlatform"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.TargetUpdate {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balanceAccount
        case accountHolder
        case balancePlatform
        case other(String)
    }
}

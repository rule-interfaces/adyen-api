import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformChargebackLogic: Hashable, Sendable, JSON.Coded {
        public var behavior: Adyen.Payment.PlatformChargebackLogic.Behavior?
        @Named("costAllocationAccount")
        public var costAllocationAccount: String?
        @Named("targetAccount")
        public var targetAccount: String?

        public init(behavior: Adyen.Payment.PlatformChargebackLogic.Behavior? = nil, costAllocationAccount: String? = nil, targetAccount: String? = nil) {
            self.behavior = behavior
            self.costAllocationAccount = costAllocationAccount
            self.targetAccount = targetAccount
        }
    }
}

extension Adyen.Payment.PlatformChargebackLogic.Behavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductAccordingToSplitRatio": .deductAccordingToSplitRatio
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductAccordingToSplitRatio: "deductAccordingToSplitRatio"
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.PlatformChargebackLogic {
    public enum Behavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductAccordingToSplitRatio
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

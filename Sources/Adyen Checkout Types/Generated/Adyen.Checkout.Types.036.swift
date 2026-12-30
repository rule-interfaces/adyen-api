import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformChargebackLogic: Hashable, Sendable, JSON.Coded {
        public var behavior: Adyen.Checkout.PlatformChargebackLogic.Behavior?
        @Named("costAllocationAccount")
        public var costAllocationAccount: String?
        @Named("targetAccount")
        public var targetAccount: String?

        public init(behavior: Adyen.Checkout.PlatformChargebackLogic.Behavior? = nil, costAllocationAccount: String? = nil, targetAccount: String? = nil) {
            self.behavior = behavior
            self.costAllocationAccount = costAllocationAccount
            self.targetAccount = targetAccount
        }
    }
}

extension Adyen.Checkout.PlatformChargebackLogic.Behavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            case "deductAccordingToSplitRatio": .deductAccordingToSplitRatio
            case "deductFromLiableAccount": .deductFromLiableAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .deductAccordingToSplitRatio: "deductAccordingToSplitRatio"
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PlatformChargebackLogic {
    public enum Behavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromOneBalanceAccount
        case deductAccordingToSplitRatio
        case deductFromLiableAccount
        case other(String)
    }
}

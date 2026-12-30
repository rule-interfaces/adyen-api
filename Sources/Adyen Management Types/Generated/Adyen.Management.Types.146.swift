import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitConfigurationLogic: Hashable, Sendable, JSON.Coded {
        public var commission: Adyen.Management.Commission
        @Named("acquiringFees")
        public var acquiringFees: Adyen.Management.SplitConfigurationLogic.AcquiringFees?
        @Named("additionalCommission")
        public var additionalCommission: Adyen.Management.AdditionalCommission?
        @Named("adyenCommission")
        public var adyenCommission: Adyen.Management.SplitConfigurationLogic.AdyenCommission?
        @Named("adyenFees")
        public var adyenFees: Adyen.Management.SplitConfigurationLogic.AdyenFees?
        @Named("adyenMarkup")
        public var adyenMarkup: Adyen.Management.SplitConfigurationLogic.AdyenMarkup?
        public var chargeback: Adyen.Management.SplitConfigurationLogic.Chargeback?
        @Named("chargebackCostAllocation")
        public var chargebackCostAllocation: Adyen.Management.SplitConfigurationLogic.ChargebackCostAllocation?
        public var dcc: Adyen.Management.SplitDcc?
        public var interchange: Adyen.Management.SplitConfigurationLogic.Interchange?
        @Named("paymentFee")
        public var paymentFee: Adyen.Management.SplitConfigurationLogic.PaymentFee?
        public var refund: Adyen.Management.SplitConfigurationLogic.Refund?
        @Named("refundCostAllocation")
        public var refundCostAllocation: Adyen.Management.SplitConfigurationLogic.RefundCostAllocation?
        public var remainder: Adyen.Management.SplitConfigurationLogic.Remainder?
        @Named("schemeFee")
        public var schemeFee: Adyen.Management.SplitConfigurationLogic.SchemeFee?
        @Named("splitLogicId")
        public var splitLogicId: String?
        public var surcharge: Adyen.Management.SplitConfigurationLogic.Surcharge?
        public var tip: Adyen.Management.SplitConfigurationLogic.Tip?

        public init(
            commission: Adyen.Management.Commission,
            acquiringFees: Adyen.Management.SplitConfigurationLogic.AcquiringFees? = nil,
            additionalCommission: Adyen.Management.AdditionalCommission? = nil,
            adyenCommission: Adyen.Management.SplitConfigurationLogic.AdyenCommission? = nil,
            adyenFees: Adyen.Management.SplitConfigurationLogic.AdyenFees? = nil,
            adyenMarkup: Adyen.Management.SplitConfigurationLogic.AdyenMarkup? = nil,
            chargeback: Adyen.Management.SplitConfigurationLogic.Chargeback? = nil,
            chargebackCostAllocation: Adyen.Management.SplitConfigurationLogic.ChargebackCostAllocation? = nil,
            dcc: Adyen.Management.SplitDcc? = nil,
            interchange: Adyen.Management.SplitConfigurationLogic.Interchange? = nil,
            paymentFee: Adyen.Management.SplitConfigurationLogic.PaymentFee? = nil,
            refund: Adyen.Management.SplitConfigurationLogic.Refund? = nil,
            refundCostAllocation: Adyen.Management.SplitConfigurationLogic.RefundCostAllocation? = nil,
            remainder: Adyen.Management.SplitConfigurationLogic.Remainder? = nil,
            schemeFee: Adyen.Management.SplitConfigurationLogic.SchemeFee? = nil,
            splitLogicId: String? = nil,
            surcharge: Adyen.Management.SplitConfigurationLogic.Surcharge? = nil,
            tip: Adyen.Management.SplitConfigurationLogic.Tip? = nil
        ) {
            self.commission = commission
            self.acquiringFees = acquiringFees
            self.additionalCommission = additionalCommission
            self.adyenCommission = adyenCommission
            self.adyenFees = adyenFees
            self.adyenMarkup = adyenMarkup
            self.chargeback = chargeback
            self.chargebackCostAllocation = chargebackCostAllocation
            self.dcc = dcc
            self.interchange = interchange
            self.paymentFee = paymentFee
            self.refund = refund
            self.refundCostAllocation = refundCostAllocation
            self.remainder = remainder
            self.schemeFee = schemeFee
            self.splitLogicId = splitLogicId
            self.surcharge = surcharge
            self.tip = tip
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.AcquiringFees {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.AdyenCommission {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.AdyenFees {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.AdyenMarkup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.Chargeback {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            case "deductAccordingToSplitRatio": .deductAccordingToSplitRatio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .deductAccordingToSplitRatio: "deductAccordingToSplitRatio"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.ChargebackCostAllocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.Interchange {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.PaymentFee {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.Refund {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            case "deductAccordingToSplitRatio": .deductAccordingToSplitRatio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .deductAccordingToSplitRatio: "deductAccordingToSplitRatio"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.RefundCostAllocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.Remainder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addToLiableAccount": .addToLiableAccount
            case "addToOneBalanceAccount": .addToOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addToLiableAccount: "addToLiableAccount"
        case .addToOneBalanceAccount: "addToOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.SchemeFee {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "deductFromLiableAccount": .deductFromLiableAccount
            case "deductFromOneBalanceAccount": .deductFromOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deductFromLiableAccount: "deductFromLiableAccount"
        case .deductFromOneBalanceAccount: "deductFromOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.Surcharge {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addToLiableAccount": .addToLiableAccount
            case "addToOneBalanceAccount": .addToOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addToLiableAccount: "addToLiableAccount"
        case .addToOneBalanceAccount: "addToOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic.Tip {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addToLiableAccount": .addToLiableAccount
            case "addToOneBalanceAccount": .addToOneBalanceAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addToLiableAccount: "addToLiableAccount"
        case .addToOneBalanceAccount: "addToOneBalanceAccount"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum AcquiringFees: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum AdyenCommission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum AdyenFees: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum AdyenMarkup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum Chargeback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case deductAccordingToSplitRatio
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum ChargebackCostAllocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum Interchange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum PaymentFee: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum Refund: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case deductAccordingToSplitRatio
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum RefundCostAllocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum Remainder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToLiableAccount
        case addToOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum SchemeFee: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum Surcharge: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToLiableAccount
        case addToOneBalanceAccount
        case other(String)
    }
}

extension Adyen.Management.SplitConfigurationLogic {
    public enum Tip: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToLiableAccount
        case addToOneBalanceAccount
        case other(String)
    }
}

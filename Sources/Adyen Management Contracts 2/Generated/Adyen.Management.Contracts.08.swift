public import Adyen_Management_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SplitLogic: SplitLogic.Interface, Sendable {
        public protocol Interface {
            func update(
                merchantId: String,
                splitConfigurationId: String,
                ruleId: String,
                splitLogicId: String,
                _ request: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update
            ) async throws(Adyen.Management.Failure) -> Adyen.Management.SplitConfiguration
        }
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic: HTTP.Interface {}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v3/merchants"
        \.merchantId
        "splitConfigurations"
        \.splitConfigurationId
        "rules"
        \.ruleId
        "splitLogic"
        \.splitLogicId
        HTTP.Body.json(AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.self)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic {
    public enum Request {}
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var commission: Adyen.Management.Commission
        @Named("acquiringFees")
        public var acquiringFees: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AcquiringFees?
        @Named("additionalCommission")
        public var additionalCommission: Adyen.Management.AdditionalCommission?
        @Named("adyenCommission")
        public var adyenCommission: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenCommission?
        @Named("adyenFees")
        public var adyenFees: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenFees?
        @Named("adyenMarkup")
        public var adyenMarkup: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenMarkup?
        public var chargeback: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Chargeback?
        @Named("chargebackCostAllocation")
        public var chargebackCostAllocation: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.ChargebackCostAllocation?
        public var dcc: Adyen.Management.SplitDcc?
        public var interchange: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Interchange?
        @Named("paymentFee")
        public var paymentFee: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.PaymentFee?
        public var refund: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Refund?
        @Named("refundCostAllocation")
        public var refundCostAllocation: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.RefundCostAllocation?
        public var remainder: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Remainder?
        @Named("schemeFee")
        public var schemeFee: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.SchemeFee?
        @Named("splitLogicId")
        public var splitLogicId: String?
        public var surcharge: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Surcharge?
        public var tip: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Tip?

        public init(
            commission: Adyen.Management.Commission,
            acquiringFees: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AcquiringFees? = nil,
            additionalCommission: Adyen.Management.AdditionalCommission? = nil,
            adyenCommission: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenCommission? = nil,
            adyenFees: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenFees? = nil,
            adyenMarkup: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenMarkup? = nil,
            chargeback: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Chargeback? = nil,
            chargebackCostAllocation: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.ChargebackCostAllocation? = nil,
            dcc: Adyen.Management.SplitDcc? = nil,
            interchange: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Interchange? = nil,
            paymentFee: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.PaymentFee? = nil,
            refund: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Refund? = nil,
            refundCostAllocation: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.RefundCostAllocation? = nil,
            remainder: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Remainder? = nil,
            schemeFee: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.SchemeFee? = nil,
            splitLogicId: String? = nil,
            surcharge: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Surcharge? = nil,
            tip: AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Tip? = nil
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AcquiringFees {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenCommission {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenFees {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.AdyenMarkup {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Chargeback {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.ChargebackCostAllocation {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Interchange {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.PaymentFee {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Refund {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.RefundCostAllocation {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Remainder {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.SchemeFee {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Surcharge {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update.Tip {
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

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum AcquiringFees: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum AdyenCommission: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum AdyenFees: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum AdyenMarkup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum Chargeback: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case deductAccordingToSplitRatio
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum ChargebackCostAllocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum Interchange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum PaymentFee: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum Refund: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case deductAccordingToSplitRatio
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum RefundCostAllocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum Remainder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToLiableAccount
        case addToOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum SchemeFee: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deductFromLiableAccount
        case deductFromOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum Surcharge: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToLiableAccount
        case addToOneBalanceAccount
        case other(String)
    }
}

extension AdyenManagementContracts2.Merchants.SplitConfigurations.Rules.SplitLogic.Request.Update {
    public enum Tip: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToLiableAccount
        case addToOneBalanceAccount
        case other(String)
    }
}

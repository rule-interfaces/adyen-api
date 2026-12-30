public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionPatchSplit: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Checkout.SessionPatchSplit.TypeValue
        public var account: String?
        public var amount: Adyen.Checkout.SessionPatchSplitAmount?
        public var description: String?
        public var reference: String?

        public init(
            type: Adyen.Checkout.SessionPatchSplit.TypeValue,
            account: String? = nil,
            amount: Adyen.Checkout.SessionPatchSplitAmount? = nil,
            description: String? = nil,
            reference: String? = nil
        ) {
            self.type = type
            self.account = account
            self.amount = amount
            self.description = description
            self.reference = reference
        }
    }
}

extension Adyen.Checkout.SessionPatchSplit.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Default": .`default`
            case "PaymentFee": .paymentFee
            case "VAT": .vat
            case "Commission": .commission
            case "MarketPlace": .marketPlace
            case "Verification": .verification
            case "BalanceAccount": .balanceAccount
            case "Remainder": .remainder
            case "Surcharge": .surcharge
            case "Tip": .tip
            case "TopUp": .topUp
            case "AcquiringFees": .acquiringFees
            case "Interchange": .interchange
            case "SchemeFee": .schemeFee
            case "AdyenFees": .adyenFees
            case "AdyenCommission": .adyenCommission
            case "AdyenMarkup": .adyenMarkup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "Default"
        case .paymentFee: "PaymentFee"
        case .vat: "VAT"
        case .commission: "Commission"
        case .marketPlace: "MarketPlace"
        case .verification: "Verification"
        case .balanceAccount: "BalanceAccount"
        case .remainder: "Remainder"
        case .surcharge: "Surcharge"
        case .tip: "Tip"
        case .topUp: "TopUp"
        case .acquiringFees: "AcquiringFees"
        case .interchange: "Interchange"
        case .schemeFee: "SchemeFee"
        case .adyenFees: "AdyenFees"
        case .adyenCommission: "AdyenCommission"
        case .adyenMarkup: "AdyenMarkup"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.SessionPatchSplit {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case paymentFee
        case vat
        case commission
        case marketPlace
        case verification
        case balanceAccount
        case remainder
        case surcharge
        case tip
        case topUp
        case acquiringFees
        case interchange
        case schemeFee
        case adyenFees
        case adyenCommission
        case adyenMarkup
        case other(String)
    }
}

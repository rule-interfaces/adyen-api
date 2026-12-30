import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformPayment: Hashable, Sendable, JSON.Coded {
        public var account: String?
        public var description: String?
        @Named("modificationMerchantReference")
        public var modificationMerchantReference: String?
        @Named("modificationPspReference")
        public var modificationPspReference: String?
        @Named("paymentMerchantReference")
        public var paymentMerchantReference: String?
        @Named("paymentPspReference")
        public var paymentPspReference: String?
        public var reference: String?
        public var type: Adyen.Webhooks.Payments.PlatformPayment.TypeValue?

        public init(
            account: String? = nil,
            description: String? = nil,
            modificationMerchantReference: String? = nil,
            modificationPspReference: String? = nil,
            paymentMerchantReference: String? = nil,
            paymentPspReference: String? = nil,
            reference: String? = nil,
            type: Adyen.Webhooks.Payments.PlatformPayment.TypeValue? = nil
        ) {
            self.account = account
            self.description = description
            self.modificationMerchantReference = modificationMerchantReference
            self.modificationPspReference = modificationPspReference
            self.paymentMerchantReference = paymentMerchantReference
            self.paymentPspReference = paymentPspReference
            self.reference = reference
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Payments.PlatformPayment.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AcquiringFees": .acquiringFees
            case "AdyenCommission": .adyenCommission
            case "AdyenFees": .adyenFees
            case "AdyenMarkup": .adyenMarkup
            case "BalanceAccount": .balanceAccount
            case "ChargebackRemainder": .chargebackRemainder
            case "Commission": .commission
            case "DCCMarkup": .dccMarkup
            case "DCCPlatformCommission": .dccPlatformCommission
            case "Default": .`default`
            case "Interchange": .interchange
            case "PaymentFee": .paymentFee
            case "Remainder": .remainder
            case "SchemeFee": .schemeFee
            case "Surcharge": .surcharge
            case "Tip": .tip
            case "TopUp": .topUp
            case "VAT": .vat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acquiringFees: "AcquiringFees"
        case .adyenCommission: "AdyenCommission"
        case .adyenFees: "AdyenFees"
        case .adyenMarkup: "AdyenMarkup"
        case .balanceAccount: "BalanceAccount"
        case .chargebackRemainder: "ChargebackRemainder"
        case .commission: "Commission"
        case .dccMarkup: "DCCMarkup"
        case .dccPlatformCommission: "DCCPlatformCommission"
        case .`default`: "Default"
        case .interchange: "Interchange"
        case .paymentFee: "PaymentFee"
        case .remainder: "Remainder"
        case .schemeFee: "SchemeFee"
        case .surcharge: "Surcharge"
        case .tip: "Tip"
        case .topUp: "TopUp"
        case .vat: "VAT"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Payments.PlatformPayment {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acquiringFees
        case adyenCommission
        case adyenFees
        case adyenMarkup
        case balanceAccount
        case chargebackRemainder
        case commission
        case dccMarkup
        case dccPlatformCommission
        case `default`
        case interchange
        case paymentFee
        case remainder
        case schemeFee
        case surcharge
        case tip
        case topUp
        case vat
        case other(String)
    }
}

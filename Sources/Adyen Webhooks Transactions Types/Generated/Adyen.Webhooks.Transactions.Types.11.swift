import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformPayment: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Webhooks.Transactions.PlatformPayment.TypeValue.platformPayment)
        public let type: Adyen.Webhooks.Transactions.PlatformPayment.TypeValue
        @Named("modificationMerchantReference")
        public var modificationMerchantReference: String?
        @Named("modificationPspReference")
        public var modificationPspReference: String?
        @Named("paymentMerchantReference")
        public var paymentMerchantReference: String?
        @Named("platformPaymentType")
        public var platformPaymentType: Adyen.Webhooks.Transactions.PlatformPayment.PlatformPaymentType?
        @Named("pspPaymentReference")
        public var pspPaymentReference: String?

        public init(
            modificationMerchantReference: String? = nil,
            modificationPspReference: String? = nil,
            paymentMerchantReference: String? = nil,
            platformPaymentType: Adyen.Webhooks.Transactions.PlatformPayment.PlatformPaymentType? = nil,
            pspPaymentReference: String? = nil
        ) {
            self.modificationMerchantReference = modificationMerchantReference
            self.modificationPspReference = modificationPspReference
            self.paymentMerchantReference = paymentMerchantReference
            self.platformPaymentType = platformPaymentType
            self.pspPaymentReference = pspPaymentReference
            self.type = .platformPayment
        }

        private init(
            type: Adyen.Webhooks.Transactions.PlatformPayment.TypeValue,
            modificationMerchantReference: String?,
            modificationPspReference: String?,
            paymentMerchantReference: String?,
            platformPaymentType: Adyen.Webhooks.Transactions.PlatformPayment.PlatformPaymentType?,
            pspPaymentReference: String?
        ) {
            self.type = type
            self.modificationMerchantReference = modificationMerchantReference
            self.modificationPspReference = modificationPspReference
            self.paymentMerchantReference = paymentMerchantReference
            self.platformPaymentType = platformPaymentType
            self.pspPaymentReference = pspPaymentReference
        }
    }
}

extension Adyen.Webhooks.Transactions.PlatformPayment.PlatformPaymentType {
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

extension Adyen.Webhooks.Transactions.PlatformPayment.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transactions.PlatformPayment {
    public enum PlatformPaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Adyen.Webhooks.Transactions.PlatformPayment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case platformPayment
    }
}

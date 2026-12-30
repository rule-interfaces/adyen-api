public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutgoingTransferNotificationData: Hashable, Sendable, JSON.Coded {
        public var counterparty: Adyen.Webhooks.Payments.Counterparty
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Payments.ResourceReference?
        public var amount: Adyen.Webhooks.Payments.Amount?
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Webhooks.Payments.ResourceReference?
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        @Named("merchantData")
        public var merchantData: Adyen.Webhooks.Payments.MerchantData?
        public var modification: Adyen.Webhooks.Payments.NotificationModificationData?
        @Named("originalAmount")
        public var originalAmount: Adyen.Webhooks.Payments.Amount?
        @Named("paymentId")
        public var paymentId: String?
        @Named("paymentInstrument")
        public var paymentInstrument: Adyen.Webhooks.Payments.ResourceReference?
        @Named("platformPayment")
        public var platformPayment: Adyen.Webhooks.Payments.PlatformPayment?
        @Named("processingType")
        public var processingType: Adyen.Webhooks.Payments.OutgoingTransferNotificationData.ProcessingType?
        @Named("purposeCode")
        public var purposeCode: String?
        public var reference: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        @Named("relayedAuthorisationData")
        public var relayedAuthorisationData: Adyen.Webhooks.Payments.RelayedAuthorisationData?
        public var status: String?
        @Named("threeDSecure")
        public var threeDSecure: Adyen.Webhooks.Payments.ThreeDSecure?
        @Named("transactionRulesResult")
        public var transactionRulesResult: Adyen.Webhooks.Payments.TransactionRulesResult?
        @Named("valueDate")
        public var valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            counterparty: Adyen.Webhooks.Payments.Counterparty,
            accountHolder: Adyen.Webhooks.Payments.ResourceReference? = nil,
            amount: Adyen.Webhooks.Payments.Amount? = nil,
            balanceAccount: Adyen.Webhooks.Payments.ResourceReference? = nil,
            balancePlatform: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            merchantData: Adyen.Webhooks.Payments.MerchantData? = nil,
            modification: Adyen.Webhooks.Payments.NotificationModificationData? = nil,
            originalAmount: Adyen.Webhooks.Payments.Amount? = nil,
            paymentId: String? = nil,
            paymentInstrument: Adyen.Webhooks.Payments.ResourceReference? = nil,
            platformPayment: Adyen.Webhooks.Payments.PlatformPayment? = nil,
            processingType: Adyen.Webhooks.Payments.OutgoingTransferNotificationData.ProcessingType? = nil,
            purposeCode: String? = nil,
            reference: String? = nil,
            referenceForBeneficiary: String? = nil,
            relayedAuthorisationData: Adyen.Webhooks.Payments.RelayedAuthorisationData? = nil,
            status: String? = nil,
            threeDSecure: Adyen.Webhooks.Payments.ThreeDSecure? = nil,
            transactionRulesResult: Adyen.Webhooks.Payments.TransactionRulesResult? = nil,
            valueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.counterparty = counterparty
            self.accountHolder = accountHolder
            self.amount = amount
            self.balanceAccount = balanceAccount
            self.balancePlatform = balancePlatform
            self.creationDate = creationDate
            self.description = description
            self.id = id
            self.merchantData = merchantData
            self.modification = modification
            self.originalAmount = originalAmount
            self.paymentId = paymentId
            self.paymentInstrument = paymentInstrument
            self.platformPayment = platformPayment
            self.processingType = processingType
            self.purposeCode = purposeCode
            self.reference = reference
            self.referenceForBeneficiary = referenceForBeneficiary
            self.relayedAuthorisationData = relayedAuthorisationData
            self.status = status
            self.threeDSecure = threeDSecure
            self.transactionRulesResult = transactionRulesResult
            self.valueDate = valueDate
        }
    }
}

extension Adyen.Webhooks.Payments.OutgoingTransferNotificationData.ProcessingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atmWithdraw": .atmWithdraw
            case "balanceInquiry": .balanceInquiry
            case "ecommerce": .ecommerce
            case "moto": .moto
            case "pos": .pos
            case "purchaseWithCashback": .purchaseWithCashback
            case "recurring": .recurring
            case "token": .token
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmWithdraw: "atmWithdraw"
        case .balanceInquiry: "balanceInquiry"
        case .ecommerce: "ecommerce"
        case .moto: "moto"
        case .pos: "pos"
        case .purchaseWithCashback: "purchaseWithCashback"
        case .recurring: "recurring"
        case .token: "token"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Payments.OutgoingTransferNotificationData {
    public enum ProcessingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmWithdraw
        case balanceInquiry
        case ecommerce
        case moto
        case pos
        case purchaseWithCashback
        case recurring
        case token
        case unknown
        case other(String)
    }
}

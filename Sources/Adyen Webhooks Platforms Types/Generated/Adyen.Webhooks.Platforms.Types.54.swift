public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Transaction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Webhooks.Platforms.Amount?
        @Named("bankAccountDetail")
        public var bankAccountDetail: Adyen.Webhooks.Platforms.BankAccountDetail?
        @Named("captureMerchantReference")
        public var captureMerchantReference: String?
        @Named("capturePspReference")
        public var capturePspReference: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("destinationAccountCode")
        public var destinationAccountCode: String?
        @Named("disputePspReference")
        public var disputePspReference: String?
        @Named("disputeReasonCode")
        public var disputeReasonCode: String?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("paymentPspReference")
        public var paymentPspReference: String?
        @Named("payoutPspReference")
        public var payoutPspReference: String?
        @Named("pspReference")
        public var pspReference: String?
        @Named("sourceAccountCode")
        public var sourceAccountCode: String?
        @Named("transactionStatus")
        public var transactionStatus: Adyen.Webhooks.Platforms.Transaction.TransactionStatus?
        @Named("transferCode")
        public var transferCode: String?

        @inline(never)
        public init(
            amount: Adyen.Webhooks.Platforms.Amount? = nil,
            bankAccountDetail: Adyen.Webhooks.Platforms.BankAccountDetail? = nil,
            captureMerchantReference: String? = nil,
            capturePspReference: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            destinationAccountCode: String? = nil,
            disputePspReference: String? = nil,
            disputeReasonCode: String? = nil,
            merchantReference: String? = nil,
            paymentPspReference: String? = nil,
            payoutPspReference: String? = nil,
            pspReference: String? = nil,
            sourceAccountCode: String? = nil,
            transactionStatus: Adyen.Webhooks.Platforms.Transaction.TransactionStatus? = nil,
            transferCode: String? = nil
        ) {
            self.amount = amount
            self.bankAccountDetail = bankAccountDetail
            self.captureMerchantReference = captureMerchantReference
            self.capturePspReference = capturePspReference
            self.creationDate = creationDate
            self.description = description
            self.destinationAccountCode = destinationAccountCode
            self.disputePspReference = disputePspReference
            self.disputeReasonCode = disputeReasonCode
            self.merchantReference = merchantReference
            self.paymentPspReference = paymentPspReference
            self.payoutPspReference = payoutPspReference
            self.pspReference = pspReference
            self.sourceAccountCode = sourceAccountCode
            self.transactionStatus = transactionStatus
            self.transferCode = transferCode
        }
    }
}

extension Adyen.Webhooks.Platforms.Transaction.TransactionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BalanceNotPaidOutTransfer": .balanceNotPaidOutTransfer
            case "BalancePlatformFundTransfer": .balancePlatformFundTransfer
            case "BalancePlatformSweep": .balancePlatformSweep
            case "BalancePlatformSweepReturned": .balancePlatformSweepReturned
            case "Chargeback": .chargeback
            case "ChargebackCorrection": .chargebackCorrection
            case "ChargebackCorrectionReceived": .chargebackCorrectionReceived
            case "ChargebackReceived": .chargebackReceived
            case "ChargebackReversed": .chargebackReversed
            case "ChargebackReversedCorrection": .chargebackReversedCorrection
            case "ChargebackReversedCorrectionReceived": .chargebackReversedCorrectionReceived
            case "ChargebackReversedReceived": .chargebackReversedReceived
            case "Converted": .converted
            case "CreditClosed": .creditClosed
            case "CreditFailed": .creditFailed
            case "CreditReversed": .creditReversed
            case "CreditReversedReceived": .creditReversedReceived
            case "CreditSuspended": .creditSuspended
            case "Credited": .credited
            case "DebitFailed": .debitFailed
            case "DebitReversedReceived": .debitReversedReceived
            case "Debited": .debited
            case "DebitedReversed": .debitedReversed
            case "DepositCorrectionCredited": .depositCorrectionCredited
            case "DepositCorrectionDebited": .depositCorrectionDebited
            case "DepositCorrectionReceived": .depositCorrectionReceived
            case "Fee": .fee
            case "FeeReceived": .feeReceived
            case "FundTransfer": .fundTransfer
            case "FundTransferReversed": .fundTransferReversed
            case "InvoiceDeductionCredited": .invoiceDeductionCredited
            case "InvoiceDeductionDebited": .invoiceDeductionDebited
            case "InvoiceDeductionReceived": .invoiceDeductionReceived
            case "ManualCorrected": .manualCorrected
            case "ManualCorrectionCredited": .manualCorrectionCredited
            case "ManualCorrectionDebited": .manualCorrectionDebited
            case "MerchantPayin": .merchantPayin
            case "MerchantPayinReceived": .merchantPayinReceived
            case "MerchantPayinReversed": .merchantPayinReversed
            case "Payout": .payout
            case "PayoutReversed": .payoutReversed
            case "PendingCredit": .pendingCredit
            case "PendingDebit": .pendingDebit
            case "PendingFundTransfer": .pendingFundTransfer
            case "ReCredited": .reCredited
            case "ReCreditedReceived": .reCreditedReceived
            case "SecondChargeback": .secondChargeback
            case "SecondChargebackCorrection": .secondChargebackCorrection
            case "SecondChargebackCorrectionReceived": .secondChargebackCorrectionReceived
            case "SecondChargebackReceived": .secondChargebackReceived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balanceNotPaidOutTransfer: "BalanceNotPaidOutTransfer"
        case .balancePlatformFundTransfer: "BalancePlatformFundTransfer"
        case .balancePlatformSweep: "BalancePlatformSweep"
        case .balancePlatformSweepReturned: "BalancePlatformSweepReturned"
        case .chargeback: "Chargeback"
        case .chargebackCorrection: "ChargebackCorrection"
        case .chargebackCorrectionReceived: "ChargebackCorrectionReceived"
        case .chargebackReceived: "ChargebackReceived"
        case .chargebackReversed: "ChargebackReversed"
        case .chargebackReversedCorrection: "ChargebackReversedCorrection"
        case .chargebackReversedCorrectionReceived: "ChargebackReversedCorrectionReceived"
        case .chargebackReversedReceived: "ChargebackReversedReceived"
        case .converted: "Converted"
        case .creditClosed: "CreditClosed"
        case .creditFailed: "CreditFailed"
        case .creditReversed: "CreditReversed"
        case .creditReversedReceived: "CreditReversedReceived"
        case .creditSuspended: "CreditSuspended"
        case .credited: "Credited"
        case .debitFailed: "DebitFailed"
        case .debitReversedReceived: "DebitReversedReceived"
        case .debited: "Debited"
        case .debitedReversed: "DebitedReversed"
        case .depositCorrectionCredited: "DepositCorrectionCredited"
        case .depositCorrectionDebited: "DepositCorrectionDebited"
        case .depositCorrectionReceived: "DepositCorrectionReceived"
        case .fee: "Fee"
        case .feeReceived: "FeeReceived"
        case .fundTransfer: "FundTransfer"
        case .fundTransferReversed: "FundTransferReversed"
        case .invoiceDeductionCredited: "InvoiceDeductionCredited"
        case .invoiceDeductionDebited: "InvoiceDeductionDebited"
        case .invoiceDeductionReceived: "InvoiceDeductionReceived"
        case .manualCorrected: "ManualCorrected"
        case .manualCorrectionCredited: "ManualCorrectionCredited"
        case .manualCorrectionDebited: "ManualCorrectionDebited"
        case .merchantPayin: "MerchantPayin"
        case .merchantPayinReceived: "MerchantPayinReceived"
        case .merchantPayinReversed: "MerchantPayinReversed"
        case .payout: "Payout"
        case .payoutReversed: "PayoutReversed"
        case .pendingCredit: "PendingCredit"
        case .pendingDebit: "PendingDebit"
        case .pendingFundTransfer: "PendingFundTransfer"
        case .reCredited: "ReCredited"
        case .reCreditedReceived: "ReCreditedReceived"
        case .secondChargeback: "SecondChargeback"
        case .secondChargebackCorrection: "SecondChargebackCorrection"
        case .secondChargebackCorrectionReceived: "SecondChargebackCorrectionReceived"
        case .secondChargebackReceived: "SecondChargebackReceived"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.Transaction {
    public enum TransactionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balanceNotPaidOutTransfer
        case balancePlatformFundTransfer
        case balancePlatformSweep
        case balancePlatformSweepReturned
        case chargeback
        case chargebackCorrection
        case chargebackCorrectionReceived
        case chargebackReceived
        case chargebackReversed
        case chargebackReversedCorrection
        case chargebackReversedCorrectionReceived
        case chargebackReversedReceived
        case converted
        case creditClosed
        case creditFailed
        case creditReversed
        case creditReversedReceived
        case creditSuspended
        case credited
        case debitFailed
        case debitReversedReceived
        case debited
        case debitedReversed
        case depositCorrectionCredited
        case depositCorrectionDebited
        case depositCorrectionReceived
        case fee
        case feeReceived
        case fundTransfer
        case fundTransferReversed
        case invoiceDeductionCredited
        case invoiceDeductionDebited
        case invoiceDeductionReceived
        case manualCorrected
        case manualCorrectionCredited
        case manualCorrectionDebited
        case merchantPayin
        case merchantPayinReceived
        case merchantPayinReversed
        case payout
        case payoutReversed
        case pendingCredit
        case pendingDebit
        case pendingFundTransfer
        case reCredited
        case reCreditedReceived
        case secondChargeback
        case secondChargebackCorrection
        case secondChargebackCorrectionReceived
        case secondChargebackReceived
        case other(String)
    }
}

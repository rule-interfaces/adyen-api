public import Adyen_Platforms_Fund_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsFundContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountHolderTransactionList: AccountHolderTransactionList.Interface, Sendable {
        public protocol Interface {
            func list(
                _ request: AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List
            ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.AccountHolderTransactionListResponse>
        }
    }
}

extension AdyenPlatformsFundContracts.API.AccountHolderTransactionList: HTTP.Interface {}

extension AdyenPlatformsFundContracts.API.AccountHolderTransactionList.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Fund/v6/accountHolderTransactionList"
        HTTP.Body.json(AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Fund.AccountHolderTransactionListResponse.Codec>>, Adyen.Platforms.Fund.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Fund.AccountHolderTransactionListResponse.coder)), or: Adyen.Platforms.Fund.Failure.refusal)
    }
}

extension AdyenPlatformsFundContracts.API.AccountHolderTransactionList {
    public enum Request {}
}

extension AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("transactionListsPerAccount")
        public var transactionListsPerAccount: [Adyen.Platforms.Fund.TransactionListForAccount]?
        @Named("transactionStatuses")
        public var transactionStatuses: [AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List.TransactionStatuses]?

        public init(
            accountHolderCode: String,
            transactionListsPerAccount: [Adyen.Platforms.Fund.TransactionListForAccount]? = nil,
            transactionStatuses: [AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List.TransactionStatuses]? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.transactionListsPerAccount = transactionListsPerAccount
            self.transactionStatuses = transactionStatuses
        }
    }
}

extension AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List.TransactionStatuses {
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

extension AdyenPlatformsFundContracts.API.AccountHolderTransactionList.Request.List {
    public enum TransactionStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenPlatformsFundContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accountHolderBalance: AdyenPlatformsFundContracts.API.AccountHolderBalance { get }
            var accountHolderTransactionList: AdyenPlatformsFundContracts.API.AccountHolderTransactionList { get }
            var debitAccountHolder: AdyenPlatformsFundContracts.API.DebitAccountHolder { get }
            var payoutAccountHolder: AdyenPlatformsFundContracts.API.PayoutAccountHolder { get }
            var refundFundsTransfer: AdyenPlatformsFundContracts.API.RefundFundsTransfer { get }
            var refundNotPaidOutTransfers: AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers { get }
            var setupBeneficiary: AdyenPlatformsFundContracts.API.SetupBeneficiary { get }
            var transferFunds: AdyenPlatformsFundContracts.API.TransferFunds { get }
        }
    }
}

extension AdyenPlatformsFundContracts.API: HTTP.Interface {}

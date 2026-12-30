public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenPlatformsAccountContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var checkAccountHolder: AdyenPlatformsAccountContracts.API.CheckAccountHolder { get }
            var closeAccount: AdyenPlatformsAccountContracts.API.CloseAccount { get }
            var closeAccountHolder: AdyenPlatformsAccountContracts.API.CloseAccountHolder { get }
            var closeStores: AdyenPlatformsAccountContracts.API.CloseStores { get }
            var createAccount: AdyenPlatformsAccountContracts.API.CreateAccount { get }
            var createAccountHolder: AdyenPlatformsAccountContracts.API.CreateAccountHolder { get }
            var deleteBankAccounts: AdyenPlatformsAccountContracts.API.DeleteBankAccounts { get }
            var deleteLegalArrangements: AdyenPlatformsAccountContracts.API.DeleteLegalArrangements { get }
            var deletePayoutMethods: AdyenPlatformsAccountContracts.API.DeletePayoutMethods { get }
            var deleteShareholders: AdyenPlatformsAccountContracts.API.DeleteShareholders { get }
            var deleteSignatories: AdyenPlatformsAccountContracts.API.DeleteSignatories { get }
            var getAccountHolder: AdyenPlatformsAccountContracts.API.GetAccountHolder { get }
            var getTaxForm: AdyenPlatformsAccountContracts.API.GetTaxForm { get }
            var getUploadedDocuments: AdyenPlatformsAccountContracts.API.GetUploadedDocuments { get }
            var suspendAccountHolder: AdyenPlatformsAccountContracts.API.SuspendAccountHolder { get }
            var unSuspendAccountHolder: AdyenPlatformsAccountContracts.API.UnSuspendAccountHolder { get }
            var updateAccount: AdyenPlatformsAccountContracts.API.UpdateAccount { get }
            var updateAccountHolder: AdyenPlatformsAccountContracts.API.UpdateAccountHolder { get }
            var updateAccountHolderState: AdyenPlatformsAccountContracts.API.UpdateAccountHolderState { get }
            var uploadDocument: AdyenPlatformsAccountContracts.API.UploadDocument { get }
        }
    }
}

extension AdyenPlatformsAccountContracts.API: HTTP.Interface {}

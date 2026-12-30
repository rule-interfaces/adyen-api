public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenOpenBankingContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountVerification: AccountVerification.Interface, Sendable {
        public protocol Interface {
            var reports: AdyenOpenBankingContracts.API.AccountVerification.Reports { get }
            var routes: AdyenOpenBankingContracts.API.AccountVerification.Routes { get }
        }
    }
}

extension AdyenOpenBankingContracts.API.AccountVerification: HTTP.Interface {}

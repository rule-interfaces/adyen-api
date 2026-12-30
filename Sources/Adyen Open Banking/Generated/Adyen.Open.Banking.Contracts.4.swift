public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenOpenBankingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var accountVerification: AdyenOpenBankingContracts.API.AccountVerification { get }
        }
    }
}

extension AdyenOpenBankingContracts.API: HTTP.Interface {}

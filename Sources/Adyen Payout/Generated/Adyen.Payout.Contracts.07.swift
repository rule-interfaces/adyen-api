public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenPayoutContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var confirmThirdParty: AdyenPayoutContracts.API.ConfirmThirdParty { get }
            var declineThirdParty: AdyenPayoutContracts.API.DeclineThirdParty { get }
            var payout: AdyenPayoutContracts.API.Payout { get }
            var storeDetail: AdyenPayoutContracts.API.StoreDetail { get }
            var storeDetailAndSubmitThirdParty: AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty { get }
            var submitThirdParty: AdyenPayoutContracts.API.SubmitThirdParty { get }
        }
    }
}

extension AdyenPayoutContracts.API: HTTP.Interface {}

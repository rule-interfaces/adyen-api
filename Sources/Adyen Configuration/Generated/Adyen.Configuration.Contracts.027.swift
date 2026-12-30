public import Adyen_Configuration_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenConfigurationContracts.API.PaymentInstruments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkTokens: NetworkTokens.Interface, Sendable {
        public protocol Interface {
            func list(paymentInstrumentId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.ListNetworkTokensResponse
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokens: HTTP.Interface {}

extension AdyenConfigurationContracts.API.PaymentInstruments.NetworkTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/paymentInstruments"
        \.paymentInstrumentId
        "networkTokens"
    }
}

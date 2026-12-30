public import Adyen_Configuration_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenConfigurationContracts.API.PaymentInstrumentGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransactionRules: TransactionRules.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRulesResponse
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstrumentGroups.TransactionRules: HTTP.Interface {}

extension AdyenConfigurationContracts.API.PaymentInstrumentGroups.TransactionRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/paymentInstrumentGroups"
        \.id
        "transactionRules"
    }
}

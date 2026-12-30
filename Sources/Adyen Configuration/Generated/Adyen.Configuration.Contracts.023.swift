public import Adyen_Configuration_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentInstrumentGroups: PaymentInstrumentGroups.Interface, Sendable {
        public protocol Interface {
            var transactionRules: AdyenConfigurationContracts.API.PaymentInstrumentGroups.TransactionRules { get }
            func create(_ request: AdyenConfigurationContracts.API.PaymentInstrumentGroups.Request.Create) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrumentGroup
            func get(id: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PaymentInstrumentGroup
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstrumentGroups: HTTP.Interface {}

extension AdyenConfigurationContracts.API.PaymentInstrumentGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/paymentInstrumentGroups"
        HTTP.Body.json(AdyenConfigurationContracts.API.PaymentInstrumentGroups.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstrumentGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/paymentInstrumentGroups"
        \.id
    }
}

extension AdyenConfigurationContracts.API.PaymentInstrumentGroups {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.PaymentInstrumentGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatform")
        public var balancePlatform: String
        @Named("txVariant")
        public var txVariant: String
        public var description: String?
        public var properties: [String: String]?
        public var reference: String?

        public init(balancePlatform: String, txVariant: String, description: String? = nil, properties: [String: String]? = nil, reference: String? = nil) {
            self.balancePlatform = balancePlatform
            self.txVariant = txVariant
            self.description = description
            self.properties = properties
            self.reference = reference
        }
    }
}

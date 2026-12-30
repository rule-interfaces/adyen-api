public import Adyen_Configuration_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mandates: Mandates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AdyenConfigurationContracts.API.Mandates.Request.ListQuery) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.ListMandatesResponse
            func get(mandateId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.Mandate
            func update(mandateId: String, _ request: AdyenConfigurationContracts.API.Mandates.Request.Update) async throws(Adyen.Configuration.Failure)
            func cancel(mandateId: String) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.Mandates: HTTP.Interface {}

extension AdyenConfigurationContracts.API.Mandates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/mandates"
        HTTP.Query.form(AdyenConfigurationContracts.API.Mandates.Request.ListQuery.self)
    }
}

extension AdyenConfigurationContracts.API.Mandates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/mandates"
        \.mandateId
    }
}

extension AdyenConfigurationContracts.API.Mandates.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/mandates"
        \.mandateId
        HTTP.Body.json(AdyenConfigurationContracts.API.Mandates.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.Mandates.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/mandates"
        \.mandateId
        "cancel"
    }
}

extension AdyenConfigurationContracts.API.Mandates {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.Mandates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        public var cursor: String?

        public init(balanceAccountId: String? = nil, paymentInstrumentId: String? = nil, cursor: String? = nil) {
            self.balanceAccountId = balanceAccountId
            self.paymentInstrumentId = paymentInstrumentId
            self.cursor = cursor
        }
    }
}

extension AdyenConfigurationContracts.API.Mandates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?

        public init(paymentInstrumentId: String? = nil) {
            self.paymentInstrumentId = paymentInstrumentId
        }
    }
}

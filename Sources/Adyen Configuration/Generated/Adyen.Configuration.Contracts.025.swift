public import Adyen_Configuration_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenConfigurationContracts.API.PaymentInstruments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthorisedCardUsers: AuthorisedCardUsers.Interface, Sendable {
        public protocol Interface {
            func list(paymentInstrumentId: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AuthorisedCardUsers
            func create(paymentInstrumentId: String, _ request: AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Request.Create) async throws(Adyen.Configuration.Failure)
            func update(paymentInstrumentId: String, _ request: AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Request.Update) async throws(Adyen.Configuration.Failure)
            func delete(paymentInstrumentId: String) async throws(Adyen.Configuration.Failure)
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers: HTTP.Interface {}

extension AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "bcl/v2/paymentInstruments"
        \.paymentInstrumentId
        "authorisedCardUsers"
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "bcl/v2/paymentInstruments"
        \.paymentInstrumentId
        "authorisedCardUsers"
        HTTP.Body.json(AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Request.Create.self)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "bcl/v2/paymentInstruments"
        \.paymentInstrumentId
        "authorisedCardUsers"
        HTTP.Body.json(AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Request.Update.self)
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "bcl/v2/paymentInstruments"
        \.paymentInstrumentId
        "authorisedCardUsers"
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers {
    public enum Request {}
}

extension AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("legalEntityIds")
        public var legalEntityIds: [String]?

        public init(legalEntityIds: [String]? = nil) {
            self.legalEntityIds = legalEntityIds
        }
    }
}

extension AdyenConfigurationContracts.API.PaymentInstruments.AuthorisedCardUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("legalEntityIds")
        public var legalEntityIds: [String]?

        public init(legalEntityIds: [String]? = nil) {
            self.legalEntityIds = legalEntityIds
        }
    }
}

public import Adyen_Capital_Types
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

extension AdyenCapitalContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DynamicOffers: DynamicOffers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AdyenCapitalContracts.API.DynamicOffers.Request.ListQuery) async throws(Adyen.Capital.Failure) -> Adyen.Capital.GetDynamicOffersResponse
            func calculate(id: String, _ request: AdyenCapitalContracts.API.DynamicOffers.Request.Calculate) async throws(Adyen.Capital.Failure) -> Adyen.Capital.CalculatedGrantOffer
            func grantOffer(id: String, _ request: AdyenCapitalContracts.API.DynamicOffers.Request.GrantOffer) async throws(Adyen.Capital.Failure) -> Adyen.Capital.GrantOffer
        }
    }
}

extension AdyenCapitalContracts.API.DynamicOffers: HTTP.Interface {}

extension AdyenCapitalContracts.API.DynamicOffers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "capital/v1/dynamicOffers"
        HTTP.Query.form(AdyenCapitalContracts.API.DynamicOffers.Request.ListQuery.self)
    }
}

extension AdyenCapitalContracts.API.DynamicOffers.Calculate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "capital/v1/dynamicOffers"
        \.id
        "calculate"
        HTTP.Body.json(AdyenCapitalContracts.API.DynamicOffers.Request.Calculate.self)
    }
}

extension AdyenCapitalContracts.API.DynamicOffers.GrantOffer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "capital/v1/dynamicOffers"
        \.id
        "grantOffer"
        HTTP.Body.json(AdyenCapitalContracts.API.DynamicOffers.Request.GrantOffer.self)
    }
}

extension AdyenCapitalContracts.API.DynamicOffers {
    public enum Request {}
}

extension AdyenCapitalContracts.API.DynamicOffers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        @Named("financingType")
        public var financingType: AdyenCapitalContracts.API.DynamicOffers.Request.ListQuery.FinancingType?

        public init(accountHolderId: String, financingType: AdyenCapitalContracts.API.DynamicOffers.Request.ListQuery.FinancingType? = nil) {
            self.accountHolderId = accountHolderId
            self.financingType = financingType
        }
    }
}

extension AdyenCapitalContracts.API.DynamicOffers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Calculate: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Capital.Amount

        public init(amount: Adyen.Capital.Amount) {
            self.amount = amount
        }
    }
}

extension AdyenCapitalContracts.API.DynamicOffers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantOffer: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Capital.Amount

        public init(amount: Adyen.Capital.Amount) {
            self.amount = amount
        }
    }
}

extension AdyenCapitalContracts.API.DynamicOffers.Request.ListQuery.FinancingType {
    public var description: String { rawValue }
}

extension AdyenCapitalContracts.API.DynamicOffers.Request.ListQuery {
    public enum FinancingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hardwareFinancing
        case businessFinancing
    }
}

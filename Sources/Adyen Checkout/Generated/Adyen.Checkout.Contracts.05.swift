public import Adyen_Checkout_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenCheckoutContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DonationCampaigns: DonationCampaigns.Interface, Sendable {
        public protocol Interface {
            func list(
                _ headers: AdyenCheckoutContracts.API.DonationCampaigns.Request.ListHeaders,
                _ request: AdyenCheckoutContracts.API.DonationCampaigns.Request.List
            ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.DonationCampaignsResponse
        }
    }
}

extension AdyenCheckoutContracts.API.DonationCampaigns: HTTP.Interface {}

extension AdyenCheckoutContracts.API.DonationCampaigns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v72/donationCampaigns"
        HTTP.Header.record(AdyenCheckoutContracts.API.DonationCampaigns.Request.ListHeaders.self)
        HTTP.Body.json(AdyenCheckoutContracts.API.DonationCampaigns.Request.List.self)
    }
}

extension AdyenCheckoutContracts.API.DonationCampaigns {
    public enum Request {}
}

extension AdyenCheckoutContracts.API.DonationCampaigns.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension AdyenCheckoutContracts.API.DonationCampaigns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var currency: String
        @Named("merchantAccount")
        public var merchantAccount: String
        public var label: String?
        public var locale: String?
        public var store: String?

        public init(currency: String, merchantAccount: String, label: String? = nil, locale: String? = nil, store: String? = nil) {
            self.currency = currency
            self.merchantAccount = merchantAccount
            self.label = label
            self.locale = locale
            self.store = store
        }
    }
}

extension AdyenCheckoutContracts.API.DonationCampaigns.Request.ListHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AdyenCheckoutContracts.API.DonationCampaigns.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

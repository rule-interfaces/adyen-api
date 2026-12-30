public import Adyen_Open_Banking_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenOpenBankingContracts.API.AccountVerification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: AdyenOpenBankingContracts.API.AccountVerification.Routes.Request.Create
            ) async throws(Adyen.Open.Banking.Failure) -> Adyen.Open.Banking.AccountVerificationRoutesResponse
        }
    }
}

extension AdyenOpenBankingContracts.API.AccountVerification.Routes: HTTP.Interface {}

extension AdyenOpenBankingContracts.API.AccountVerification.Routes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "obgateway/v1/accountVerification/routes"
        HTTP.Body.json(AdyenOpenBankingContracts.API.AccountVerification.Routes.Request.Create.self)
    }
}

extension AdyenOpenBankingContracts.API.AccountVerification.Routes {
    public enum Request {}
}

extension AdyenOpenBankingContracts.API.AccountVerification.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var country: AdyenOpenBankingContracts.API.AccountVerification.Routes.Request.Create.Country
        @Named("redirectUrl")
        public var redirectUrl: String
        public var locale: String?
        public var state: String?

        public init(country: AdyenOpenBankingContracts.API.AccountVerification.Routes.Request.Create.Country, redirectUrl: String, locale: String? = nil, state: String? = nil) {
            self.country = country
            self.redirectUrl = redirectUrl
            self.locale = locale
            self.state = state
        }
    }
}

extension AdyenOpenBankingContracts.API.AccountVerification.Routes.Request.Create.Country {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SE": .se
            case "FI": .fi
            case "NO": .no
            case "DK": .dk
            case "NL": .nl
            case "IT": .it
            case "DE": .de
            case "AT": .at
            case "ES": .es
            case "PT": .pt
            case "FR": .fr
            case "GB": .gb
            case "BE": .be
            case "LV": .lv
            case "LT": .lt
            case "PL": .pl
            case "EE": .ee
            case "IE": .ie
            case "US": .us
            case "CA": .ca
            case "AU": .au
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .se: "SE"
        case .fi: "FI"
        case .no: "NO"
        case .dk: "DK"
        case .nl: "NL"
        case .it: "IT"
        case .de: "DE"
        case .at: "AT"
        case .es: "ES"
        case .pt: "PT"
        case .fr: "FR"
        case .gb: "GB"
        case .be: "BE"
        case .lv: "LV"
        case .lt: "LT"
        case .pl: "PL"
        case .ee: "EE"
        case .ie: "IE"
        case .us: "US"
        case .ca: "CA"
        case .au: "AU"
        case .other(let value): value
        }
    }
}

extension AdyenOpenBankingContracts.API.AccountVerification.Routes.Request.Create {
    public enum Country: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case se
        case fi
        case no
        case dk
        case nl
        case it
        case de
        case at
        case es
        case pt
        case fr
        case gb
        case be
        case lv
        case lt
        case pl
        case ee
        case ie
        case us
        case ca
        case au
        case other(String)
    }
}

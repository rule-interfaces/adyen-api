public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountVerificationReportResponse: Hashable, Sendable, JSON.Coded {
        public var accounts: [Adyen.Open.Banking.VerifiedAccount]
        public var country: Adyen.Open.Banking.AccountVerificationReportResponse.Country
        public var id: String

        public init(accounts: [Adyen.Open.Banking.VerifiedAccount], country: Adyen.Open.Banking.AccountVerificationReportResponse.Country, id: String) {
            self.accounts = accounts
            self.country = country
            self.id = id
        }
    }
}

extension Adyen.Open.Banking.AccountVerificationReportResponse.Country {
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

extension Adyen.Open.Banking.AccountVerificationReportResponse {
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

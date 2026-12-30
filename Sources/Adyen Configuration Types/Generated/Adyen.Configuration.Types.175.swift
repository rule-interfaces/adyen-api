import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankIdentification: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var identification: String?
        @Named("identificationType")
        public var identificationType: Adyen.Configuration.BankIdentification.IdentificationType?

        public init(country: String? = nil, identification: String? = nil, identificationType: Adyen.Configuration.BankIdentification.IdentificationType? = nil) {
            self.country = country
            self.identification = identification
            self.identificationType = identificationType
        }
    }
}

extension Adyen.Configuration.BankIdentification.IdentificationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bic": .bic
            case "iban": .iban
            case "routingNumber": .routingNumber
            case "sortCode": .sortCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bic: "bic"
        case .iban: "iban"
        case .routingNumber: "routingNumber"
        case .sortCode: "sortCode"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.BankIdentification {
    public enum IdentificationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bic
        case iban
        case routingNumber
        case sortCode
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalDocumentData: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Webhooks.Platforms.PersonalDocumentData.TypeValue
        @Named("expirationDate")
        public var expirationDate: String?
        @Named("issuerCountry")
        public var issuerCountry: String?
        @Named("issuerState")
        public var issuerState: String?
        public var number: String?

        public init(type: Adyen.Webhooks.Platforms.PersonalDocumentData.TypeValue, expirationDate: String? = nil, issuerCountry: String? = nil, issuerState: String? = nil, number: String? = nil) {
            self.type = type
            self.expirationDate = expirationDate
            self.issuerCountry = issuerCountry
            self.issuerState = issuerState
            self.number = number
        }
    }
}

extension Adyen.Webhooks.Platforms.PersonalDocumentData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRIVINGLICENSE": .drivinglicense
            case "ID": .id
            case "PASSPORT": .passport
            case "SOCIALSECURITY": .socialsecurity
            case "VISA": .visa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .drivinglicense: "DRIVINGLICENSE"
        case .id: "ID"
        case .passport: "PASSPORT"
        case .socialsecurity: "SOCIALSECURITY"
        case .visa: "VISA"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.PersonalDocumentData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case drivinglicense
        case id
        case passport
        case socialsecurity
        case visa
        case other(String)
    }
}

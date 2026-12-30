import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentificationData: Hashable, Sendable, JSON.Coded {
        public var type: Adyen.Legal.Entity.IdentificationData.TypeValue
        @Named("cardNumber")
        public var cardNumber: String?
        @Named("expiryDate")
        public var expiryDate: String?
        @Named("issuerCountry")
        public var issuerCountry: String?
        @Named("issuerState")
        public var issuerState: String?
        @Named("nationalIdExempt")
        public var nationalIdExempt: Bool?
        public var number: String?

        public init(
            type: Adyen.Legal.Entity.IdentificationData.TypeValue,
            cardNumber: String? = nil,
            expiryDate: String? = nil,
            issuerCountry: String? = nil,
            issuerState: String? = nil,
            nationalIdExempt: Bool? = nil,
            number: String? = nil
        ) {
            self.type = type
            self.cardNumber = cardNumber
            self.expiryDate = expiryDate
            self.issuerCountry = issuerCountry
            self.issuerState = issuerState
            self.nationalIdExempt = nationalIdExempt
            self.number = number
        }
    }
}

extension Adyen.Legal.Entity.IdentificationData.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nationalIdNumber": .nationalIdNumber
            case "passport": .passport
            case "driversLicense": .driversLicense
            case "identityCard": .identityCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nationalIdNumber: "nationalIdNumber"
        case .passport: "passport"
        case .driversLicense: "driversLicense"
        case .identityCard: "identityCard"
        case .other(let value): value
        }
    }
}

extension Adyen.Legal.Entity.IdentificationData {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nationalIdNumber
        case passport
        case driversLicense
        case identityCard
        case other(String)
    }
}

extension Adyen.Legal.Entity.IdentificationData: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "type": type as Any,
                "cardNumber": cardNumber.map { _ in "hidden" } as Any,
                "expiryDate": expiryDate as Any,
                "issuerCountry": issuerCountry as Any,
                "issuerState": issuerState as Any,
                "nationalIdExempt": nationalIdExempt as Any,
                "number": number as Any,
            ],
            displayStyle: .struct
        )
    }
}

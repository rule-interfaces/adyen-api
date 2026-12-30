import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Card: Hashable, Sendable, JSON.Coded {
        public var brand: String
        @Named("brandVariant")
        public var brandVariant: String
        @Named("cardholderName")
        public var cardholderName: String
        @Named("formFactor")
        public var formFactor: Adyen.Webhooks.Relayed.Authorisation.Card.FormFactor
        public var authentication: Adyen.Webhooks.Relayed.Authorisation.Authentication?
        public var bin: String?
        public var configuration: Adyen.Webhooks.Relayed.Authorisation.CardConfiguration?
        public var cvc: String?
        @Named("deliveryContact")
        public var deliveryContact: Adyen.Webhooks.Relayed.Authorisation.DeliveryContact?
        public var expiration: Adyen.Webhooks.Relayed.Authorisation.Expiry?
        @Named("lastFour")
        public var lastFour: String?
        public var number: String?
        @Named("threeDSecure")
        public var threeDSecure: String?
        public var usage: String?

        @inline(never)
        public init(
            brand: String,
            brandVariant: String,
            cardholderName: String,
            formFactor: Adyen.Webhooks.Relayed.Authorisation.Card.FormFactor,
            authentication: Adyen.Webhooks.Relayed.Authorisation.Authentication? = nil,
            bin: String? = nil,
            configuration: Adyen.Webhooks.Relayed.Authorisation.CardConfiguration? = nil,
            cvc: String? = nil,
            deliveryContact: Adyen.Webhooks.Relayed.Authorisation.DeliveryContact? = nil,
            expiration: Adyen.Webhooks.Relayed.Authorisation.Expiry? = nil,
            lastFour: String? = nil,
            number: String? = nil,
            threeDSecure: String? = nil,
            usage: String? = nil
        ) {
            self.brand = brand
            self.brandVariant = brandVariant
            self.cardholderName = cardholderName
            self.formFactor = formFactor
            self.authentication = authentication
            self.bin = bin
            self.configuration = configuration
            self.cvc = cvc
            self.deliveryContact = deliveryContact
            self.expiration = expiration
            self.lastFour = lastFour
            self.number = number
            self.threeDSecure = threeDSecure
            self.usage = usage
        }
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.Card.FormFactor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "physical": .physical
            case "unknown": .unknown
            case "virtual": .virtual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .physical: "physical"
        case .unknown: "unknown"
        case .virtual: "virtual"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.Card {
    public enum FormFactor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case physical
        case unknown
        case virtual
        case other(String)
    }
}

extension Adyen.Webhooks.Relayed.Authorisation.Card: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "brand": brand as Any,
                "brandVariant": brandVariant as Any,
                "cardholderName": cardholderName as Any,
                "formFactor": formFactor as Any,
                "authentication": authentication as Any,
                "bin": bin as Any,
                "configuration": configuration as Any,
                "cvc": cvc.map { _ in "hidden" } as Any,
                "deliveryContact": deliveryContact as Any,
                "expiration": expiration as Any,
                "lastFour": lastFour as Any,
                "number": number.map { _ in "hidden" } as Any,
                "threeDSecure": threeDSecure as Any,
                "usage": usage as Any,
            ],
            displayStyle: .struct
        )
    }
}

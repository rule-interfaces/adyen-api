import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardInfo: Hashable, Sendable, JSON.Coded {
        public var brand: String
        @Named("brandVariant")
        public var brandVariant: String
        @Named("cardholderName")
        public var cardholderName: String
        @Named("formFactor")
        public var formFactor: Adyen.Configuration.CardInfo.FormFactor
        public var authentication: Adyen.Configuration.Authentication?
        public var configuration: Adyen.Configuration.CardConfiguration?
        @Named("deliveryContact")
        public var deliveryContact: Adyen.Configuration.DeliveryContact?
        @Named("threeDSecure")
        public var threeDSecure: String?
        public var usage: String?

        @inline(never)
        public init(
            brand: String,
            brandVariant: String,
            cardholderName: String,
            formFactor: Adyen.Configuration.CardInfo.FormFactor,
            authentication: Adyen.Configuration.Authentication? = nil,
            configuration: Adyen.Configuration.CardConfiguration? = nil,
            deliveryContact: Adyen.Configuration.DeliveryContact? = nil,
            threeDSecure: String? = nil,
            usage: String? = nil
        ) {
            self.brand = brand
            self.brandVariant = brandVariant
            self.cardholderName = cardholderName
            self.formFactor = formFactor
            self.authentication = authentication
            self.configuration = configuration
            self.deliveryContact = deliveryContact
            self.threeDSecure = threeDSecure
            self.usage = usage
        }
    }
}

extension Adyen.Configuration.CardInfo.FormFactor {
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

extension Adyen.Configuration.CardInfo {
    public enum FormFactor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case physical
        case unknown
        case virtual
        case other(String)
    }
}

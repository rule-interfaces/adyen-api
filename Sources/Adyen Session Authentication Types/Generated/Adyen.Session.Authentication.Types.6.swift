import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Session.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstrumentResource: Hashable, Sendable, JSON.Coded {
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String
        public var type: Adyen.Session.Authentication.PaymentInstrumentResource.TypeValue?

        public init(paymentInstrumentId: String, type: Adyen.Session.Authentication.PaymentInstrumentResource.TypeValue? = nil) {
            self.paymentInstrumentId = paymentInstrumentId
            self.type = type
        }
    }
}

extension Adyen.Session.Authentication.PaymentInstrumentResource.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "legalEntity": .legalEntity
            case "accountHolder": .accountHolder
            case "paymentInstrument": .paymentInstrument
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .legalEntity: "legalEntity"
        case .accountHolder: "accountHolder"
        case .paymentInstrument: "paymentInstrument"
        case .other(let value): value
        }
    }
}

extension Adyen.Session.Authentication.PaymentInstrumentResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legalEntity
        case accountHolder
        case paymentInstrument
        case other(String)
    }
}

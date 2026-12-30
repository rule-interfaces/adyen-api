import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Session.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegalEntityResource: Hashable, Sendable, JSON.Coded {
        @Named("legalEntityId")
        public var legalEntityId: String
        public var type: Adyen.Session.Authentication.LegalEntityResource.TypeValue?

        public init(legalEntityId: String, type: Adyen.Session.Authentication.LegalEntityResource.TypeValue? = nil) {
            self.legalEntityId = legalEntityId
            self.type = type
        }
    }
}

extension Adyen.Session.Authentication.LegalEntityResource.TypeValue {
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

extension Adyen.Session.Authentication.LegalEntityResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legalEntity
        case accountHolder
        case paymentInstrument
        case other(String)
    }
}

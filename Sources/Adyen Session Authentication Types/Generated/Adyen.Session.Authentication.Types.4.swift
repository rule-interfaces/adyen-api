import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Session.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderResource: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        public var type: Adyen.Session.Authentication.AccountHolderResource.TypeValue?

        public init(accountHolderId: String, type: Adyen.Session.Authentication.AccountHolderResource.TypeValue? = nil) {
            self.accountHolderId = accountHolderId
            self.type = type
        }
    }
}

extension Adyen.Session.Authentication.AccountHolderResource.TypeValue {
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

extension Adyen.Session.Authentication.AccountHolderResource {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legalEntity
        case accountHolder
        case paymentInstrument
        case other(String)
    }
}

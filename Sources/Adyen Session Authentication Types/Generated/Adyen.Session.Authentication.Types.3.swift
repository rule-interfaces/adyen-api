public import JSON

extension Adyen.Session.Authentication {
    public enum Resource: Hashable, Sendable, JSON.Coded {
        indirect case accountHolderResource(Adyen.Session.Authentication.AccountHolderResource)
        indirect case legalEntityResource(Adyen.Session.Authentication.LegalEntityResource)
        indirect case paymentInstrumentResource(Adyen.Session.Authentication.PaymentInstrumentResource)
        case other(JSON)
    }
}

extension Adyen.Session.Authentication.Resource {
    public static var coder: Adyen.Session.Authentication.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("accountHolder") { return .accountHolderResource(try Adyen.Session.Authentication.AccountHolderResource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("legalEntity") { return .legalEntityResource(try Adyen.Session.Authentication.LegalEntityResource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("paymentInstrument") {
                    return .paymentInstrumentResource(try Adyen.Session.Authentication.PaymentInstrumentResource.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accountHolderResource(let value): try Adyen.Session.Authentication.AccountHolderResource.coder.json(value)
                case .legalEntityResource(let value): try Adyen.Session.Authentication.LegalEntityResource.coder.json(value)
                case .paymentInstrumentResource(let value): try Adyen.Session.Authentication.PaymentInstrumentResource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import JSON

extension Adyen.Checkout {
    public enum ShopperIdPaymentMethod: Hashable, Sendable, JSON.Coded {
        indirect case payToPaymentMethod(Adyen.Checkout.PayToPaymentMethod)
        indirect case upiPaymentMethod(Adyen.Checkout.UPIPaymentMethod)
        case other(JSON)
    }
}

extension Adyen.Checkout.ShopperIdPaymentMethod {
    public static var coder: Adyen.Checkout.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("payTo") { return .payToPaymentMethod(try Adyen.Checkout.PayToPaymentMethod.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("upi_collect") { return .upiPaymentMethod(try Adyen.Checkout.UPIPaymentMethod.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .payToPaymentMethod(let value): try Adyen.Checkout.PayToPaymentMethod.coder.json(value)
                case .upiPaymentMethod(let value): try Adyen.Checkout.UPIPaymentMethod.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

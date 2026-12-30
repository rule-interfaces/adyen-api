import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GivexInfo: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String
        public var password: String
        @Named("paymentFlow")
        public var paymentFlow: Adyen.Management.GivexInfo.PaymentFlow
        public var username: String

        public init(currencyCode: String, password: String, paymentFlow: Adyen.Management.GivexInfo.PaymentFlow, username: String) {
            self.currencyCode = currencyCode
            self.password = password
            self.paymentFlow = paymentFlow
            self.username = username
        }
    }
}

extension Adyen.Management.GivexInfo.PaymentFlow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ecommerce": .ecommerce
            case "POS": .pos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommerce: "Ecommerce"
        case .pos: "POS"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.GivexInfo {
    public enum PaymentFlow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case pos
        case other(String)
    }
}

extension Adyen.Management.GivexInfo: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "currencyCode": currencyCode as Any,
                "password": "hidden",
                "paymentFlow": paymentFlow as Any,
                "username": username as Any,
            ],
            displayStyle: .struct
        )
    }
}

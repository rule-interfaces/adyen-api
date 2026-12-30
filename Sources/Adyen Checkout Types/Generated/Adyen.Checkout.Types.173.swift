import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutThreeDS2Action: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.CheckoutThreeDS2Action.TypeValue
        @Named("authorisationToken")
        public var authorisationToken: String?
        @Named("paymentData")
        public var paymentData: String?
        @Named("paymentMethodType")
        public var paymentMethodType: String?
        public var subtype: String?
        public var token: String?
        public var url: String?

        public init(authorisationToken: String? = nil, paymentData: String? = nil, paymentMethodType: String? = nil, subtype: String? = nil, token: String? = nil, url: String? = nil) {
            self.authorisationToken = authorisationToken
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.subtype = subtype
            self.token = token
            self.url = url
            self.type = .threeDs2
        }

        private init(
            type: Adyen.Checkout.CheckoutThreeDS2Action.TypeValue,
            authorisationToken: String?,
            paymentData: String?,
            paymentMethodType: String?,
            subtype: String?,
            token: String?,
            url: String?
        ) {
            self.type = type
            self.authorisationToken = authorisationToken
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.subtype = subtype
            self.token = token
            self.url = url
        }
    }
}

extension Adyen.Checkout.CheckoutThreeDS2Action.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CheckoutThreeDS2Action {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threeDs2 = "threeDS2"
    }
}

extension Adyen.Checkout.CheckoutThreeDS2Action: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "authorisationToken": authorisationToken.map { _ in "hidden" } as Any,
                "paymentData": paymentData as Any,
                "paymentMethodType": paymentMethodType as Any,
                "subtype": subtype as Any,
                "token": token as Any,
                "url": url as Any,
            ],
            displayStyle: .struct
        )
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutDelegatedAuthenticationAction: Hashable, Sendable, JSON.Coded {
        public let type: Adyen.Checkout.CheckoutDelegatedAuthenticationAction.TypeValue
        @Named("authorisationToken")
        public var authorisationToken: String?
        @Named("paymentData")
        public var paymentData: String?
        @Named("paymentMethodType")
        public var paymentMethodType: String?
        public var token: String?
        public var url: String?

        public init(authorisationToken: String? = nil, paymentData: String? = nil, paymentMethodType: String? = nil, token: String? = nil, url: String? = nil) {
            self.authorisationToken = authorisationToken
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.token = token
            self.url = url
            self.type = .delegatedAuthentication
        }

        private init(
            type: Adyen.Checkout.CheckoutDelegatedAuthenticationAction.TypeValue,
            authorisationToken: String?,
            paymentData: String?,
            paymentMethodType: String?,
            token: String?,
            url: String?
        ) {
            self.type = type
            self.authorisationToken = authorisationToken
            self.paymentData = paymentData
            self.paymentMethodType = paymentMethodType
            self.token = token
            self.url = url
        }
    }
}

extension Adyen.Checkout.CheckoutDelegatedAuthenticationAction.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CheckoutDelegatedAuthenticationAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delegatedAuthentication
    }
}

extension Adyen.Checkout.CheckoutDelegatedAuthenticationAction: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "authorisationToken": authorisationToken.map { _ in "hidden" } as Any,
                "paymentData": paymentData as Any,
                "paymentMethodType": paymentMethodType as Any,
                "token": token as Any,
                "url": url as Any,
            ],
            displayStyle: .struct
        )
    }
}

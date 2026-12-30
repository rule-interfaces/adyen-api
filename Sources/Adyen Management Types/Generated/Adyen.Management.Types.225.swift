import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GivexResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        public var password: String?
        @Named("paymentFlow")
        public var paymentFlow: String?
        public var username: String?

        public init(currencyCode: String? = nil, password: String? = nil, paymentFlow: String? = nil, username: String? = nil) {
            self.currencyCode = currencyCode
            self.password = password
            self.paymentFlow = paymentFlow
            self.username = username
        }
    }
}

extension Adyen.Management.GivexResponseInfo: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "currencyCode": currencyCode as Any,
                "password": password.map { _ in "hidden" } as Any,
                "paymentFlow": paymentFlow as Any,
                "username": username as Any,
            ],
            displayStyle: .struct
        )
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonPayDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.AmazonPayDetails.TypeValue.amazonpay)
        public let type: Adyen.Checkout.AmazonPayDetails.TypeValue
        @Named("amazonPayToken")
        public var amazonPayToken: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("checkoutSessionId")
        public var checkoutSessionId: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(amazonPayToken: String? = nil, checkoutAttemptId: String? = nil, checkoutSessionId: String? = nil, sdkData: String? = nil) {
            self.amazonPayToken = amazonPayToken
            self.checkoutAttemptId = checkoutAttemptId
            self.checkoutSessionId = checkoutSessionId
            self.sdkData = sdkData
            self.type = .amazonpay
        }

        private init(type: Adyen.Checkout.AmazonPayDetails.TypeValue, amazonPayToken: String?, checkoutAttemptId: String?, checkoutSessionId: String?, sdkData: String?) {
            self.type = type
            self.amazonPayToken = amazonPayToken
            self.checkoutAttemptId = checkoutAttemptId
            self.checkoutSessionId = checkoutSessionId
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.AmazonPayDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.AmazonPayDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonpay
    }
}

extension Adyen.Checkout.AmazonPayDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "amazonPayToken": amazonPayToken.map { _ in "hidden" } as Any,
                "checkoutAttemptId": checkoutAttemptId as Any,
                "checkoutSessionId": checkoutSessionId as Any,
                "sdkData": sdkData as Any,
            ],
            displayStyle: .struct
        )
    }
}

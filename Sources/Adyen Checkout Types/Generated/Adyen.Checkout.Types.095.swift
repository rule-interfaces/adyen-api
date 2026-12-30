import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayToDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.PayToDetails.TypeValue.payto)
        public let type: Adyen.Checkout.PayToDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("shopperAccountIdentifier")
        public var shopperAccountIdentifier: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(checkoutAttemptId: String? = nil, recurringDetailReference: String? = nil, sdkData: String? = nil, shopperAccountIdentifier: String? = nil, storedPaymentMethodId: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.shopperAccountIdentifier = shopperAccountIdentifier
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .payto
        }

        private init(
            type: Adyen.Checkout.PayToDetails.TypeValue,
            checkoutAttemptId: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            shopperAccountIdentifier: String?,
            storedPaymentMethodId: String?
        ) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.shopperAccountIdentifier = shopperAccountIdentifier
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.PayToDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.PayToDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case payto
    }
}

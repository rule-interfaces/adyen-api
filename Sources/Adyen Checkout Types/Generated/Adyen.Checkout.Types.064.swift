import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuPayDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.AuPayDetails.TypeValue.aupay)
        public let type: Adyen.Checkout.AuPayDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(checkoutAttemptId: String? = nil, recurringDetailReference: String? = nil, sdkData: String? = nil, storedPaymentMethodId: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .aupay
        }

        private init(type: Adyen.Checkout.AuPayDetails.TypeValue, checkoutAttemptId: String?, recurringDetailReference: String?, sdkData: String?, storedPaymentMethodId: String?) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.AuPayDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.AuPayDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aupay
    }
}

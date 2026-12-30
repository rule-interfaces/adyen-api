import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdealDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.IdealDetails.TypeValue.ideal)
        public let type: Adyen.Checkout.IdealDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        public var issuer: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(checkoutAttemptId: String? = nil, issuer: String? = nil, recurringDetailReference: String? = nil, sdkData: String? = nil, storedPaymentMethodId: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.issuer = issuer
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .ideal
        }

        private init(type: Adyen.Checkout.IdealDetails.TypeValue, checkoutAttemptId: String?, issuer: String?, recurringDetailReference: String?, sdkData: String?, storedPaymentMethodId: String?) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.issuer = issuer
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.IdealDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.IdealDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ideal
    }
}

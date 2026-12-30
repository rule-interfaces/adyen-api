import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VippsDetails: Hashable, Sendable, JSON.Coded {
        @Named("telephoneNumber")
        public var telephoneNumber: String
        @Absent(Adyen.Checkout.VippsDetails.TypeValue.vipps)
        public let type: Adyen.Checkout.VippsDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(telephoneNumber: String, checkoutAttemptId: String? = nil, recurringDetailReference: String? = nil, sdkData: String? = nil, storedPaymentMethodId: String? = nil) {
            self.telephoneNumber = telephoneNumber
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .vipps
        }

        private init(
            telephoneNumber: String,
            type: Adyen.Checkout.VippsDetails.TypeValue,
            checkoutAttemptId: String?,
            recurringDetailReference: String?,
            sdkData: String?,
            storedPaymentMethodId: String?
        ) {
            self.telephoneNumber = telephoneNumber
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.VippsDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.VippsDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vipps
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixDetails: Hashable, Sendable, JSON.Coded {
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("pixRecurring")
        public var pixRecurring: Adyen.Checkout.PixRecurring?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var type: String?

        public init(
            checkoutAttemptId: String? = nil,
            pixRecurring: Adyen.Checkout.PixRecurring? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            type: String? = nil
        ) {
            self.checkoutAttemptId = checkoutAttemptId
            self.pixRecurring = pixRecurring
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = type
        }
    }
}

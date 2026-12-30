import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AncvDetails: Hashable, Sendable, JSON.Coded {
        @Named("beneficiaryId")
        public var beneficiaryId: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var type: String?

        public init(
            beneficiaryId: String? = nil,
            checkoutAttemptId: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            type: String? = nil
        ) {
            self.beneficiaryId = beneficiaryId
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = type
        }
    }
}

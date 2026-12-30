import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlikDetails: Hashable, Sendable, JSON.Coded {
        @Named("blikCode")
        public var blikCode: String?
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
            blikCode: String? = nil,
            checkoutAttemptId: String? = nil,
            recurringDetailReference: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            type: String? = nil
        ) {
            self.blikCode = blikCode
            self.checkoutAttemptId = checkoutAttemptId
            self.recurringDetailReference = recurringDetailReference
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = type
        }
    }
}

extension Adyen.Checkout.BlikDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "blikCode": blikCode.map { _ in "hidden" } as Any,
                "checkoutAttemptId": checkoutAttemptId as Any,
                "recurringDetailReference": recurringDetailReference as Any,
                "sdkData": sdkData as Any,
                "storedPaymentMethodId": storedPaymentMethodId as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashAppDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.CashAppDetails.TypeValue.cashapp)
        public let type: Adyen.Checkout.CashAppDetails.TypeValue
        public var cashtag: String?
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("customerId")
        public var customerId: String?
        @Named("grantId")
        public var grantId: String?
        @Named("onFileGrantId")
        public var onFileGrantId: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("requestId")
        public var requestId: String?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?
        public var subtype: String?

        public init(
            cashtag: String? = nil,
            checkoutAttemptId: String? = nil,
            customerId: String? = nil,
            grantId: String? = nil,
            onFileGrantId: String? = nil,
            recurringDetailReference: String? = nil,
            requestId: String? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil,
            subtype: String? = nil
        ) {
            self.cashtag = cashtag
            self.checkoutAttemptId = checkoutAttemptId
            self.customerId = customerId
            self.grantId = grantId
            self.onFileGrantId = onFileGrantId
            self.recurringDetailReference = recurringDetailReference
            self.requestId = requestId
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
            self.type = .cashapp
        }

        private init(
            type: Adyen.Checkout.CashAppDetails.TypeValue,
            cashtag: String?,
            checkoutAttemptId: String?,
            customerId: String?,
            grantId: String?,
            onFileGrantId: String?,
            recurringDetailReference: String?,
            requestId: String?,
            sdkData: String?,
            storedPaymentMethodId: String?,
            subtype: String?
        ) {
            self.type = type
            self.cashtag = cashtag
            self.checkoutAttemptId = checkoutAttemptId
            self.customerId = customerId
            self.grantId = grantId
            self.onFileGrantId = onFileGrantId
            self.recurringDetailReference = recurringDetailReference
            self.requestId = requestId
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.subtype = subtype
        }
    }
}

extension Adyen.Checkout.CashAppDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CashAppDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cashapp
    }
}

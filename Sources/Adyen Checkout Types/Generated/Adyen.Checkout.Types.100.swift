import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PixPayByBankDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.PixPayByBankDetails.TypeValue.paybybankPix)
        public let type: Adyen.Checkout.PixPayByBankDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("deviceId")
        public var deviceId: String?
        public var issuer: String?
        @Named("recurringDetailReference")
        public var recurringDetailReference: String?
        @Named("riskSignals")
        public var riskSignals: Adyen.Checkout.PixPayByBankRiskSignals?
        @Named("sdkData")
        public var sdkData: String?
        @Named("storedPaymentMethodId")
        public var storedPaymentMethodId: String?

        public init(
            checkoutAttemptId: String? = nil,
            deviceId: String? = nil,
            issuer: String? = nil,
            recurringDetailReference: String? = nil,
            riskSignals: Adyen.Checkout.PixPayByBankRiskSignals? = nil,
            sdkData: String? = nil,
            storedPaymentMethodId: String? = nil
        ) {
            self.checkoutAttemptId = checkoutAttemptId
            self.deviceId = deviceId
            self.issuer = issuer
            self.recurringDetailReference = recurringDetailReference
            self.riskSignals = riskSignals
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
            self.type = .paybybankPix
        }

        private init(
            type: Adyen.Checkout.PixPayByBankDetails.TypeValue,
            checkoutAttemptId: String?,
            deviceId: String?,
            issuer: String?,
            recurringDetailReference: String?,
            riskSignals: Adyen.Checkout.PixPayByBankRiskSignals?,
            sdkData: String?,
            storedPaymentMethodId: String?
        ) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.deviceId = deviceId
            self.issuer = issuer
            self.recurringDetailReference = recurringDetailReference
            self.riskSignals = riskSignals
            self.sdkData = sdkData
            self.storedPaymentMethodId = storedPaymentMethodId
        }
    }
}

extension Adyen.Checkout.PixPayByBankDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.PixPayByBankDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paybybankPix = "paybybank_pix"
    }
}

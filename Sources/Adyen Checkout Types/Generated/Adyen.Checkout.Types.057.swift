import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffirmDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.AffirmDetails.TypeValue.affirm)
        public let type: Adyen.Checkout.AffirmDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("financingProgram")
        public var financingProgram: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(checkoutAttemptId: String? = nil, financingProgram: String? = nil, sdkData: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.financingProgram = financingProgram
            self.sdkData = sdkData
            self.type = .affirm
        }

        private init(type: Adyen.Checkout.AffirmDetails.TypeValue, checkoutAttemptId: String?, financingProgram: String?, sdkData: String?) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.financingProgram = financingProgram
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.AffirmDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.AffirmDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case affirm
    }
}

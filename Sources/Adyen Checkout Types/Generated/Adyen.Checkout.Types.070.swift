import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CellulantDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Checkout.CellulantDetails.TypeValue.cellulant)
        public let type: Adyen.Checkout.CellulantDetails.TypeValue
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        public var issuer: String?
        @Named("sdkData")
        public var sdkData: String?

        public init(checkoutAttemptId: String? = nil, issuer: String? = nil, sdkData: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.issuer = issuer
            self.sdkData = sdkData
            self.type = .cellulant
        }

        private init(type: Adyen.Checkout.CellulantDetails.TypeValue, checkoutAttemptId: String?, issuer: String?, sdkData: String?) {
            self.type = type
            self.checkoutAttemptId = checkoutAttemptId
            self.issuer = issuer
            self.sdkData = sdkData
        }
    }
}

extension Adyen.Checkout.CellulantDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CellulantDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cellulant
    }
}

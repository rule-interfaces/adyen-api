import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelOrderResponse: Hashable, Sendable, JSON.Coded {
        @Named("pspReference")
        public var pspReference: String
        @Named("resultCode")
        public let resultCode: Adyen.Checkout.CancelOrderResponse.ResultCode

        public init(pspReference: String) {
            self.pspReference = pspReference
            self.resultCode = .received
        }

        private init(pspReference: String, resultCode: Adyen.Checkout.CancelOrderResponse.ResultCode) {
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}

extension Adyen.Checkout.CancelOrderResponse.ResultCode {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CancelOrderResponse {
    public enum ResultCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case received = "Received"
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaypalUpdateOrderResponse: Hashable, Sendable, JSON.Coded {
        @Named("paymentData")
        public var paymentData: String
        public var status: Adyen.Checkout.PaypalUpdateOrderResponse.Status

        public init(paymentData: String, status: Adyen.Checkout.PaypalUpdateOrderResponse.Status) {
            self.paymentData = paymentData
            self.status = status
        }
    }
}

extension Adyen.Checkout.PaypalUpdateOrderResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "error": .error
            case "success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .error: "error"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PaypalUpdateOrderResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case error
        case success
        case other(String)
    }
}

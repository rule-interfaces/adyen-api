import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount?
        @Named("paymentMethod")
        public var paymentMethod: Adyen.Checkout.ResponsePaymentMethod?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: Adyen.Checkout.Payment.ResultCode?

        public init(
            amount: Adyen.Checkout.Amount? = nil,
            paymentMethod: Adyen.Checkout.ResponsePaymentMethod? = nil,
            pspReference: String? = nil,
            resultCode: Adyen.Checkout.Payment.ResultCode? = nil
        ) {
            self.amount = amount
            self.paymentMethod = paymentMethod
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}

extension Adyen.Checkout.Payment.ResultCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Authorised": .authorised
            case "Received": .received
            case "Pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorised: "Authorised"
        case .received: "Received"
        case .pending: "Pending"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.Payment {
    public enum ResultCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorised
        case received
        case pending
        case other(String)
    }
}

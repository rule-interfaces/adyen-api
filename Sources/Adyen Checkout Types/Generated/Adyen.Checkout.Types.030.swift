import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderResponse: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Checkout.Amount
        @Named("expiresAt")
        public var expiresAt: String
        @Named("orderData")
        public var orderData: String
        @Named("remainingAmount")
        public var remainingAmount: Adyen.Checkout.Amount
        @Named("resultCode")
        public let resultCode: Adyen.Checkout.CreateOrderResponse.ResultCode
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("fraudResult")
        public var fraudResult: Adyen.Checkout.FraudResult?
        @Named("pspReference")
        public var pspReference: String?
        public var reference: String?
        @Named("refusalReason")
        public var refusalReason: String?

        public init(
            amount: Adyen.Checkout.Amount,
            expiresAt: String,
            orderData: String,
            remainingAmount: Adyen.Checkout.Amount,
            additionalData: [String: String]? = nil,
            fraudResult: Adyen.Checkout.FraudResult? = nil,
            pspReference: String? = nil,
            reference: String? = nil,
            refusalReason: String? = nil
        ) {
            self.amount = amount
            self.expiresAt = expiresAt
            self.orderData = orderData
            self.remainingAmount = remainingAmount
            self.additionalData = additionalData
            self.fraudResult = fraudResult
            self.pspReference = pspReference
            self.reference = reference
            self.refusalReason = refusalReason
            self.resultCode = .success
        }

        private init(
            amount: Adyen.Checkout.Amount,
            expiresAt: String,
            orderData: String,
            remainingAmount: Adyen.Checkout.Amount,
            resultCode: Adyen.Checkout.CreateOrderResponse.ResultCode,
            additionalData: [String: String]?,
            fraudResult: Adyen.Checkout.FraudResult?,
            pspReference: String?,
            reference: String?,
            refusalReason: String?
        ) {
            self.amount = amount
            self.expiresAt = expiresAt
            self.orderData = orderData
            self.remainingAmount = remainingAmount
            self.resultCode = resultCode
            self.additionalData = additionalData
            self.fraudResult = fraudResult
            self.pspReference = pspReference
            self.reference = reference
            self.refusalReason = refusalReason
        }
    }
}

extension Adyen.Checkout.CreateOrderResponse.ResultCode {
    public var description: String { rawValue }
}

extension Adyen.Checkout.CreateOrderResponse {
    public enum ResultCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success = "Success"
    }
}

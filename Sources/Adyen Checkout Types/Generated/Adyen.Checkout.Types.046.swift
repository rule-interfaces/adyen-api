import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceCheckResponse: Hashable, Sendable, JSON.Coded {
        public var balance: Adyen.Checkout.Amount
        @Named("resultCode")
        public var resultCode: Adyen.Checkout.BalanceCheckResponse.ResultCode
        @Named("additionalData")
        public var additionalData: [String: String]?
        @Named("fraudResult")
        public var fraudResult: Adyen.Checkout.FraudResult?
        @Named("pspReference")
        public var pspReference: String?
        @Named("refusalReason")
        public var refusalReason: String?
        @Named("transactionLimit")
        public var transactionLimit: Adyen.Checkout.Amount?

        public init(
            balance: Adyen.Checkout.Amount,
            resultCode: Adyen.Checkout.BalanceCheckResponse.ResultCode,
            additionalData: [String: String]? = nil,
            fraudResult: Adyen.Checkout.FraudResult? = nil,
            pspReference: String? = nil,
            refusalReason: String? = nil,
            transactionLimit: Adyen.Checkout.Amount? = nil
        ) {
            self.balance = balance
            self.resultCode = resultCode
            self.additionalData = additionalData
            self.fraudResult = fraudResult
            self.pspReference = pspReference
            self.refusalReason = refusalReason
            self.transactionLimit = transactionLimit
        }
    }
}

extension Adyen.Checkout.BalanceCheckResponse.ResultCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Success": .success
            case "NotEnoughBalance": .notEnoughBalance
            case "Failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "Success"
        case .notEnoughBalance: "NotEnoughBalance"
        case .failed: "Failed"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.BalanceCheckResponse {
    public enum ResultCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case notEnoughBalance
        case failed
        case other(String)
    }
}

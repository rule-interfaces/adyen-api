import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentValidationsNameResponse: Hashable, Sendable, JSON.Coded {
        @Named("rawResponse")
        public var rawResponse: Adyen.Checkout.PaymentValidationsNameResultRawResponse?
        public var result: Adyen.Checkout.PaymentValidationsNameResultResponse?
        public var status: Adyen.Checkout.PaymentValidationsNameResponse.Status?

        public init(
            rawResponse: Adyen.Checkout.PaymentValidationsNameResultRawResponse? = nil,
            result: Adyen.Checkout.PaymentValidationsNameResultResponse? = nil,
            status: Adyen.Checkout.PaymentValidationsNameResponse.Status? = nil
        ) {
            self.rawResponse = rawResponse
            self.result = result
            self.status = status
        }
    }
}

extension Adyen.Checkout.PaymentValidationsNameResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notPerformed": .notPerformed
            case "notSupported": .notSupported
            case "performed": .performed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notPerformed: "notPerformed"
        case .notSupported: "notSupported"
        case .performed: "performed"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.PaymentValidationsNameResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notPerformed
        case notSupported
        case performed
        case other(String)
    }
}

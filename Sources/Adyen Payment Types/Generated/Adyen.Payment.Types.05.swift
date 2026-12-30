import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Payment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModificationResult: Hashable, Sendable, JSON.Coded {
        @Named("pspReference")
        public var pspReference: String
        public var response: Adyen.Payment.ModificationResult.Response
        @Named("additionalData")
        public var additionalData: [String: String]?

        public init(pspReference: String, response: Adyen.Payment.ModificationResult.Response, additionalData: [String: String]? = nil) {
            self.pspReference = pspReference
            self.response = response
            self.additionalData = additionalData
        }
    }
}

extension Adyen.Payment.ModificationResult.Response {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "[capture-received]": .captureReceived
            case "[cancel-received]": .cancelReceived
            case "[refund-received]": .refundReceived
            case "[cancelOrRefund-received]": .cancelOrRefundReceived
            case "[adjustAuthorisation-received]": .adjustAuthorisationReceived
            case "[donation-received]": .donationReceived
            case "[technical-cancel-received]": .technicalCancelReceived
            case "[voidPendingRefund-received]": .voidPendingRefundReceived
            case "Authorised": .authorised
            case "Refused": .refused
            case "Error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .captureReceived: "[capture-received]"
        case .cancelReceived: "[cancel-received]"
        case .refundReceived: "[refund-received]"
        case .cancelOrRefundReceived: "[cancelOrRefund-received]"
        case .adjustAuthorisationReceived: "[adjustAuthorisation-received]"
        case .donationReceived: "[donation-received]"
        case .technicalCancelReceived: "[technical-cancel-received]"
        case .voidPendingRefundReceived: "[voidPendingRefund-received]"
        case .authorised: "Authorised"
        case .refused: "Refused"
        case .error: "Error"
        case .other(let value): value
        }
    }
}

extension Adyen.Payment.ModificationResult {
    public enum Response: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case captureReceived
        case cancelReceived
        case refundReceived
        case cancelOrRefundReceived
        case adjustAuthorisationReceived
        case donationReceived
        case technicalCancelReceived
        case voidPendingRefundReceived
        case authorised
        case refused
        case error
        case other(String)
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateShopperIdResponse: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        public var result: Adyen.Checkout.ValidateShopperIdResponse.Result?

        public init(reason: String? = nil, result: Adyen.Checkout.ValidateShopperIdResponse.Result? = nil) {
            self.reason = reason
            self.result = result
        }
    }
}

extension Adyen.Checkout.ValidateShopperIdResponse.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALID": .valid
            case "INVALID": .invalid
            case "UNKNOWN": .unknown
            case "NOT_REQUIRED": .notRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "VALID"
        case .invalid: "INVALID"
        case .unknown: "UNKNOWN"
        case .notRequired: "NOT_REQUIRED"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ValidateShopperIdResponse {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case unknown
        case notRequired
        case other(String)
    }
}

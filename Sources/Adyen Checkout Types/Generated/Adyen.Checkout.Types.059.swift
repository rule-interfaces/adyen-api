import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlmaDetails: Hashable, Sendable, JSON.Coded {
        @Named("checkoutAttemptId")
        public var checkoutAttemptId: String?
        @Named("feeType")
        public var feeType: Adyen.Checkout.AlmaDetails.FeeType?
        @Named("sdkData")
        public var sdkData: String?
        public var type: String?

        public init(checkoutAttemptId: String? = nil, feeType: Adyen.Checkout.AlmaDetails.FeeType? = nil, sdkData: String? = nil, type: String? = nil) {
            self.checkoutAttemptId = checkoutAttemptId
            self.feeType = feeType
            self.sdkData = sdkData
            self.type = type
        }
    }
}

extension Adyen.Checkout.AlmaDetails.FeeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merchantPays": .merchantPays
            case "shopperPays": .shopperPays
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchantPays: "merchantPays"
        case .shopperPays: "shopperPays"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.AlmaDetails {
    public enum FeeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchantPays
        case shopperPays
        case other(String)
    }
}

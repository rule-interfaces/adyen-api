public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutForwardAccountUpdateResult: Hashable, Sendable, JSON.Coded {
        public var result: Adyen.Checkout.CheckoutForwardAccountUpdateResult.Result?

        public init(result: Adyen.Checkout.CheckoutForwardAccountUpdateResult.Result? = nil) {
            self.result = result
        }
    }
}

extension Adyen.Checkout.CheckoutForwardAccountUpdateResult.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CardChanged": .cardChanged
            case "CardExpiryChanged": .cardExpiryChanged
            case "CloseAccount": .closeAccount
            case "ContactCardAccountHolder": .contactCardAccountHolder
            case "Error": .error
            case "NoChange": .noChange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cardChanged: "CardChanged"
        case .cardExpiryChanged: "CardExpiryChanged"
        case .closeAccount: "CloseAccount"
        case .contactCardAccountHolder: "ContactCardAccountHolder"
        case .error: "Error"
        case .noChange: "NoChange"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.CheckoutForwardAccountUpdateResult {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cardChanged
        case cardExpiryChanged
        case closeAccount
        case contactCardAccountHolder
        case error
        case noChange
        case other(String)
    }
}

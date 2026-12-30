public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutForwardNetworkTokenResult: Hashable, Sendable, JSON.Coded {
        public var swapped: Bool?

        public init(swapped: Bool? = nil) {
            self.swapped = swapped
        }
    }
}

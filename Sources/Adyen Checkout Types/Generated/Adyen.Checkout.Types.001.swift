public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplePaySessionResponse: Hashable, Sendable, JSON.Coded {
        public var data: String

        public init(data: String) {
            self.data = data
        }
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Surcharge: Hashable, Sendable, JSON.Coded {
        public var value: Int64

        public init(value: Int64) {
            self.value = value
        }
    }
}

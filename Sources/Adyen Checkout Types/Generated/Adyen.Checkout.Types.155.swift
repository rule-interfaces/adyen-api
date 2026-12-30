public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardBrandDetails: Hashable, Sendable, JSON.Coded {
        public var healthcare: Bool?
        public var supported: Bool?
        public var type: String?

        public init(healthcare: Bool? = nil, supported: Bool? = nil, type: String? = nil) {
            self.healthcare = healthcare
            self.supported = supported
            self.type = type
        }
    }
}

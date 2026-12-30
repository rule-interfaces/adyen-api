public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TravelAgency: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var name: String?

        public init(code: String? = nil, name: String? = nil) {
            self.code = code
            self.name = name
        }
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SDKEphemPubKey: Hashable, Sendable, JSON.Coded {
        public var crv: String?
        public var kty: String?
        public var x: String?
        public var y: String?

        public init(crv: String? = nil, kty: String? = nil, x: String? = nil, y: String? = nil) {
            self.crv = crv
            self.kty = kty
            self.x = x
            self.y = y
        }
    }
}

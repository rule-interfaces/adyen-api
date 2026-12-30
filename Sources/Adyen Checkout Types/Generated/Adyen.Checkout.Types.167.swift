public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutForwardResponseFromUrl: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var headers: [String: String]?
        public var status: Int32?

        public init(body: String? = nil, headers: [String: String]? = nil, status: Int32? = nil) {
            self.body = body
            self.headers = headers
            self.status = status
        }
    }
}

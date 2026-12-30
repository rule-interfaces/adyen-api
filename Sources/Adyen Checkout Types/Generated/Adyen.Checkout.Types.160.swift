public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Phone: Hashable, Sendable, JSON.Coded {
        public var cc: String?
        public var subscriber: String?

        public init(cc: String? = nil, subscriber: String? = nil) {
            self.cc = cc
            self.subscriber = subscriber
        }
    }
}

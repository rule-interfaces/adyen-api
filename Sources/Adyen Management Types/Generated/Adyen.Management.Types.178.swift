public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Volume: Hashable, Sendable, JSON.Coded {
        public var contactless: Int32?
        public var error: Int32?
        public var normal: Int32?

        public init(contactless: Int32? = nil, error: Int32? = nil, normal: Int32? = nil) {
            self.contactless = contactless
            self.error = error
            self.normal = normal
        }
    }
}

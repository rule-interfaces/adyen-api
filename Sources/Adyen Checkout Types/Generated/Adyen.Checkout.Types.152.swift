public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalPlatform: Hashable, Sendable, JSON.Coded {
        public var integrator: String?
        public var name: String?
        public var version: String?

        public init(integrator: String? = nil, name: String? = nil, version: String? = nil) {
            self.integrator = integrator
            self.name = name
            self.version = version
        }
    }
}

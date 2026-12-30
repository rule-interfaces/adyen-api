public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalancePlatform: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var description: String?
        public var status: String?

        public init(id: String, description: String? = nil, status: String? = nil) {
            self.id = id
            self.description = description
            self.status = status
        }
    }
}

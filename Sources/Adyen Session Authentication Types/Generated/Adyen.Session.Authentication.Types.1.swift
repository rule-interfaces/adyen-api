public import JSON
public import JSON_Macros

extension Adyen.Session.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var resources: [Adyen.Session.Authentication.Resource]?
        public var roles: [String]?

        public init(resources: [Adyen.Session.Authentication.Resource]? = nil, roles: [String]? = nil) {
            self.resources = resources
            self.roles = roles
        }
    }
}

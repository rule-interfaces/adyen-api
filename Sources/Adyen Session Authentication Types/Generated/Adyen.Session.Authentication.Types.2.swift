public import JSON
public import JSON_Macros

extension Adyen.Session.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationSessionResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var token: String?

        public init(id: String? = nil, token: String? = nil) {
            self.id = id
            self.token = token
        }
    }
}

extension Adyen.Session.Authentication.AuthenticationSessionResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "token": token.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

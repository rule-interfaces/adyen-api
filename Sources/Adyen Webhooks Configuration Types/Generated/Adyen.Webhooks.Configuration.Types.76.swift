public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authentication: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var password: String?
        public var phone: Adyen.Webhooks.Configuration.Phone?

        public init(email: String? = nil, password: String? = nil, phone: Adyen.Webhooks.Configuration.Phone? = nil) {
            self.email = email
            self.password = password
            self.phone = phone
        }
    }
}

extension Adyen.Webhooks.Configuration.Authentication: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "email": email as Any,
                "password": password.map { _ in "hidden" } as Any,
                "phone": phone as Any,
            ],
            displayStyle: .struct
        )
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Url: Hashable, Sendable, JSON.Coded {
        public var encrypted: Bool?
        public var password: String?
        public var url: String?
        public var username: String?

        public init(encrypted: Bool? = nil, password: String? = nil, url: String? = nil, username: String? = nil) {
            self.encrypted = encrypted
            self.password = password
            self.url = url
            self.username = username
        }
    }
}

extension Adyen.Management.Url: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "encrypted": encrypted as Any,
                "password": password.map { _ in "hidden" } as Any,
                "url": url as Any,
                "username": username as Any,
            ],
            displayStyle: .struct
        )
    }
}

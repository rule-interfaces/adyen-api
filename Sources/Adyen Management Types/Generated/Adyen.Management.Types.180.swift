public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        public var passphrase: String?
        public var version: Int32?

        public init(identifier: String? = nil, passphrase: String? = nil, version: Int32? = nil) {
            self.identifier = identifier
            self.passphrase = passphrase
            self.version = version
        }
    }
}

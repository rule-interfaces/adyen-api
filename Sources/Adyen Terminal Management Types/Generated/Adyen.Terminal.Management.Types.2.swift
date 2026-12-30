import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Terminal.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindTerminalResponse: Hashable, Sendable, JSON.Coded {
        @Named("companyAccount")
        public var companyAccount: String
        public var terminal: String
        @Named("merchantAccount")
        public var merchantAccount: String?
        @Named("merchantInventory")
        public var merchantInventory: Bool?
        public var store: String?

        public init(companyAccount: String, terminal: String, merchantAccount: String? = nil, merchantInventory: Bool? = nil, store: String? = nil) {
            self.companyAccount = companyAccount
            self.terminal = terminal
            self.merchantAccount = merchantAccount
            self.merchantInventory = merchantInventory
            self.store = store
        }
    }
}

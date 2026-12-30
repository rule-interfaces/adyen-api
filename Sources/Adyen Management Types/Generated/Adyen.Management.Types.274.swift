import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConnectivityEthernet: Hashable, Sendable, JSON.Coded {
        @Named("ipAddress")
        public var ipAddress: String?
        @Named("linkNegotiation")
        public var linkNegotiation: String?
        @Named("macAddress")
        public var macAddress: String?

        public init(ipAddress: String? = nil, linkNegotiation: String? = nil, macAddress: String? = nil) {
            self.ipAddress = ipAddress
            self.linkNegotiation = linkNegotiation
            self.macAddress = macAddress
        }
    }
}

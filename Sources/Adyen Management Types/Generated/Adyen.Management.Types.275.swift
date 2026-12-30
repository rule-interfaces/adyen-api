import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConnectivityWifi: Hashable, Sendable, JSON.Coded {
        @Named("ipAddress")
        public var ipAddress: String?
        @Named("macAddress")
        public var macAddress: String?
        public var ssid: String?

        public init(ipAddress: String? = nil, macAddress: String? = nil, ssid: String? = nil) {
            self.ipAddress = ipAddress
            self.macAddress = macAddress
            self.ssid = ssid
        }
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalConnectivity: Hashable, Sendable, JSON.Coded {
        public var bluetooth: Adyen.Management.TerminalConnectivityBluetooth?
        public var cellular: Adyen.Management.TerminalConnectivityCellular?
        public var ethernet: Adyen.Management.TerminalConnectivityEthernet?
        public var wifi: Adyen.Management.TerminalConnectivityWifi?

        public init(
            bluetooth: Adyen.Management.TerminalConnectivityBluetooth? = nil,
            cellular: Adyen.Management.TerminalConnectivityCellular? = nil,
            ethernet: Adyen.Management.TerminalConnectivityEthernet? = nil,
            wifi: Adyen.Management.TerminalConnectivityWifi? = nil
        ) {
            self.bluetooth = bluetooth
            self.cellular = cellular
            self.ethernet = ethernet
            self.wifi = wifi
        }
    }
}

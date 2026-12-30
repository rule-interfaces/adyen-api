public import JSON
public import JSON_Macros

extension Adyen.Devices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceConnectivity: Hashable, Sendable, JSON.Coded {
        public var cellular: Adyen.Devices.DeviceConnectivityEntry?

        public init(cellular: Adyen.Devices.DeviceConnectivityEntry? = nil) {
            self.cellular = cellular
        }
    }
}

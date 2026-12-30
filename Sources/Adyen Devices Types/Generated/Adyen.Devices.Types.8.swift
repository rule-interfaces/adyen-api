import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Devices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceConnectivityEntry: Hashable, Sendable, JSON.Coded {
        public var iccid: String?
        @Named("ipAddress")
        public var ipAddress: String?
        @Named("macAddress")
        public var macAddress: String?

        public init(iccid: String? = nil, ipAddress: String? = nil, macAddress: String? = nil) {
            self.iccid = iccid
            self.ipAddress = ipAddress
            self.macAddress = macAddress
        }
    }
}

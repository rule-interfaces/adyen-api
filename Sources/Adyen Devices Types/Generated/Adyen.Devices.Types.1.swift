import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Devices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDevicesResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Adyen.Devices.ListDevicesLinks?
        public var devices: [Adyen.Devices.DeviceResponse]?

        public init(links: Adyen.Devices.ListDevicesLinks? = nil, devices: [Adyen.Devices.DeviceResponse]? = nil) {
            self.links = links
            self.devices = devices
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedDevicesResponse: Hashable, Sendable, JSON.Coded {
        @Named("uniqueDeviceIds")
        public var uniqueDeviceIds: [String]

        public init(uniqueDeviceIds: [String]) {
            self.uniqueDeviceIds = uniqueDeviceIds
        }
    }
}

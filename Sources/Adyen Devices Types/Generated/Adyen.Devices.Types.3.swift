import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Devices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        @Named("applicationFirmwareVersion")
        public var applicationFirmwareVersion: String?
        public var assignment: Adyen.Devices.DeviceAssignment?
        @Named("bluetoothFirmwareVersion")
        public var bluetoothFirmwareVersion: String?
        public var connectivity: Adyen.Devices.DeviceConnectivity?
        @Named("firmwareVersion")
        public var firmwareVersion: String?
        public var integration: Adyen.Devices.DeviceIntegration?
        public var model: String?
        @Named("osStatus")
        public var osStatus: String?
        @Named("osVersion")
        public var osVersion: String?
        public var platform: String?
        @Named("serialNumber")
        public var serialNumber: String?

        public init(
            id: String,
            type: String,
            applicationFirmwareVersion: String? = nil,
            assignment: Adyen.Devices.DeviceAssignment? = nil,
            bluetoothFirmwareVersion: String? = nil,
            connectivity: Adyen.Devices.DeviceConnectivity? = nil,
            firmwareVersion: String? = nil,
            integration: Adyen.Devices.DeviceIntegration? = nil,
            model: String? = nil,
            osStatus: String? = nil,
            osVersion: String? = nil,
            platform: String? = nil,
            serialNumber: String? = nil
        ) {
            self.id = id
            self.type = type
            self.applicationFirmwareVersion = applicationFirmwareVersion
            self.assignment = assignment
            self.bluetoothFirmwareVersion = bluetoothFirmwareVersion
            self.connectivity = connectivity
            self.firmwareVersion = firmwareVersion
            self.integration = integration
            self.model = model
            self.osStatus = osStatus
            self.osVersion = osVersion
            self.platform = platform
            self.serialNumber = serialNumber
        }
    }
}

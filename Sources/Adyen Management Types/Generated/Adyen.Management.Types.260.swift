public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Terminal: Hashable, Sendable, JSON.Coded {
        @Named("applicationFirmwareVersion")
        public var applicationFirmwareVersion: String?
        public var assignment: Adyen.Management.TerminalAssignment?
        @Named("bluetoothFirmwareVersion")
        public var bluetoothFirmwareVersion: String?
        @Named("cloudDeviceApiEndpoint")
        public var cloudDeviceApiEndpoint: String?
        public var connectivity: Adyen.Management.TerminalConnectivity?
        @Named("countryCode")
        public var countryCode: String?
        @Named("firmwareVersion")
        public var firmwareVersion: String?
        public var id: String?
        @Named("installedAPKs")
        public var installedApks: [Adyen.Management.InstalledAPKs]?
        @Named("lastActivityAt")
        public var lastActivityAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastTransactionAt")
        public var lastTransactionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var model: String?
        @Named("restartLocalTime")
        public var restartLocalTime: String?
        @Named("serialNumber")
        public var serialNumber: String?

        public init(
            applicationFirmwareVersion: String? = nil,
            assignment: Adyen.Management.TerminalAssignment? = nil,
            bluetoothFirmwareVersion: String? = nil,
            cloudDeviceApiEndpoint: String? = nil,
            connectivity: Adyen.Management.TerminalConnectivity? = nil,
            countryCode: String? = nil,
            firmwareVersion: String? = nil,
            id: String? = nil,
            installedApks: [Adyen.Management.InstalledAPKs]? = nil,
            lastActivityAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastTransactionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            model: String? = nil,
            restartLocalTime: String? = nil,
            serialNumber: String? = nil
        ) {
            self.applicationFirmwareVersion = applicationFirmwareVersion
            self.assignment = assignment
            self.bluetoothFirmwareVersion = bluetoothFirmwareVersion
            self.cloudDeviceApiEndpoint = cloudDeviceApiEndpoint
            self.connectivity = connectivity
            self.countryCode = countryCode
            self.firmwareVersion = firmwareVersion
            self.id = id
            self.installedApks = installedApks
            self.lastActivityAt = lastActivityAt
            self.lastTransactionAt = lastTransactionAt
            self.model = model
            self.restartLocalTime = restartLocalTime
            self.serialNumber = serialNumber
        }
    }
}

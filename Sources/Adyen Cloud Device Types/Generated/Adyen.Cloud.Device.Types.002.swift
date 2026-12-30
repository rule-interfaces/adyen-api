public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("deviceId")
        public var deviceId: String?
        @Named("lastSeenOnlineAt")
        public var lastSeenOnlineAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Adyen.Cloud.Device.DeviceStatusResponse.Status?

        public init(deviceId: String? = nil, lastSeenOnlineAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, status: Adyen.Cloud.Device.DeviceStatusResponse.Status? = nil) {
            self.deviceId = deviceId
            self.lastSeenOnlineAt = lastSeenOnlineAt
            self.status = status
        }
    }
}

extension Adyen.Cloud.Device.DeviceStatusResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONLINE": .online
            case "OFFLINE": .offline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .online: "ONLINE"
        case .offline: "OFFLINE"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.DeviceStatusResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case online
        case offline
        case other(String)
    }
}

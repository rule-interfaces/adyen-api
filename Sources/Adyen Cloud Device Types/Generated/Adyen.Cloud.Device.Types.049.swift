import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiagnosisResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("POIStatus")
        public var poiStatus: Adyen.Cloud.Device.POIStatus?
        @Named("HostStatus")
        public var hostStatus: [Adyen.Cloud.Device.HostStatus]?

        public init(response: Adyen.Cloud.Device.Response, poiStatus: Adyen.Cloud.Device.POIStatus? = nil, hostStatus: [Adyen.Cloud.Device.HostStatus]? = nil) {
            self.response = response
            self.poiStatus = poiStatus
            self.hostStatus = hostStatus
        }
    }
}

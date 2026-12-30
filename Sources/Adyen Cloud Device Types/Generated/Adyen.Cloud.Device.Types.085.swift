public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct POISystemData: Hashable, Sendable, JSON.Coded {
        @Named("DateTime")
        public var dateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("POISoftware")
        public var poiSoftware: Adyen.Cloud.Device.POISoftware
        @Named("POIStatus")
        public var poiStatus: Adyen.Cloud.Device.POIStatus?

        public init(dateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, poiSoftware: Adyen.Cloud.Device.POISoftware, poiStatus: Adyen.Cloud.Device.POIStatus? = nil) {
            self.dateTime = dateTime
            self.poiSoftware = poiSoftware
            self.poiStatus = poiStatus
        }
    }
}

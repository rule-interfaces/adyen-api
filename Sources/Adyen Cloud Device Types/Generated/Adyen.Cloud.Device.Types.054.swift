import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("POISystemData")
        public var poiSystemData: Adyen.Cloud.Device.POISystemData?
        @Named("TokenRequestStatus")
        public var tokenRequestStatus: Bool?

        public init(response: Adyen.Cloud.Device.Response, poiSystemData: Adyen.Cloud.Device.POISystemData? = nil, tokenRequestStatus: Bool? = nil) {
            self.response = response
            self.poiSystemData = poiSystemData
            self.tokenRequestStatus = tokenRequestStatus
        }
    }
}

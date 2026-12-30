import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnableServiceResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response

        public init(response: Adyen.Cloud.Device.Response) {
            self.response = response
        }
    }
}

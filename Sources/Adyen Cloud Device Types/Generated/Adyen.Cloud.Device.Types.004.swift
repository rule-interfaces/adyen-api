import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalAPIResponse: Hashable, Sendable, JSON.Coded {
        @Named("SaleToPOIResponse")
        public var saleToPoiResponse: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIResponse>

        public init(saleToPoiResponse: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIResponse>) {
            self.saleToPoiResponse = saleToPoiResponse
        }
    }
}

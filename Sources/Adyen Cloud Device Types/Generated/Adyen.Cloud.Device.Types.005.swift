import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalAPIRequest: Hashable, Sendable, JSON.Coded {
        @Named("SaleToPOIRequest")
        public var saleToPoiRequest: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIRequest>

        public init(saleToPoiRequest: Adyen.Cloud.Device.Indirect<Adyen.Cloud.Device.SaleToPOIRequest>) {
            self.saleToPoiRequest = saleToPoiRequest
        }
    }
}

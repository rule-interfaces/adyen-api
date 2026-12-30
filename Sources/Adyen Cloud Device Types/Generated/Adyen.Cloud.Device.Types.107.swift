import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveMobileData: Hashable, Sendable, JSON.Coded {
        @Named("MSISDN")
        public var msisdn: String
        @Named("IMSI")
        public var imsi: String?
        @Named("IMEI")
        public var imei: String?

        public init(msisdn: String, imsi: String? = nil, imei: String? = nil) {
            self.msisdn = msisdn
            self.imsi = imsi
            self.imei = imei
        }
    }
}

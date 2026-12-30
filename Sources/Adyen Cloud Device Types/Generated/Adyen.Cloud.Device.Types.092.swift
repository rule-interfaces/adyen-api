import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MobileData: Hashable, Sendable, JSON.Coded {
        @Named("MobileCountryCode")
        public var mobileCountryCode: String?
        @Named("MobileNetworkCode")
        public var mobileNetworkCode: String?
        @Named("MaskedMSISDN")
        public var maskedMsisdn: String?
        @Named("Geolocation")
        public var geolocation: Adyen.Cloud.Device.Geolocation?
        @Named("ProtectedMobileData")
        public var protectedMobileData: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SensitiveMobileData")
        public var sensitiveMobileData: Adyen.Cloud.Device.SensitiveMobileData?

        public init(
            mobileCountryCode: String? = nil,
            mobileNetworkCode: String? = nil,
            maskedMsisdn: String? = nil,
            geolocation: Adyen.Cloud.Device.Geolocation? = nil,
            protectedMobileData: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sensitiveMobileData: Adyen.Cloud.Device.SensitiveMobileData? = nil
        ) {
            self.mobileCountryCode = mobileCountryCode
            self.mobileNetworkCode = mobileNetworkCode
            self.maskedMsisdn = maskedMsisdn
            self.geolocation = geolocation
            self.protectedMobileData = protectedMobileData
            self.sensitiveMobileData = sensitiveMobileData
        }
    }
}

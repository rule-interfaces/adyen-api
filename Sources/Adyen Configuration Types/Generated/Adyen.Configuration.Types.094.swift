import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BeginScaDeviceRegistrationResponse: Hashable, Sendable, JSON.Coded {
        @Named("scaDevice")
        public var scaDevice: Adyen.Configuration.ScaDevice?
        @Named("sdkInput")
        public var sdkInput: String?

        public init(scaDevice: Adyen.Configuration.ScaDevice? = nil, sdkInput: String? = nil) {
            self.scaDevice = scaDevice
            self.sdkInput = sdkInput
        }
    }
}

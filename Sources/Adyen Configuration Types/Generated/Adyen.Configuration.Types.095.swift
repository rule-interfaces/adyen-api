import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinishScaDeviceRegistrationResponse: Hashable, Sendable, JSON.Coded {
        @Named("scaDevice")
        public var scaDevice: Adyen.Configuration.ScaDevice?

        public init(scaDevice: Adyen.Configuration.ScaDevice? = nil) {
            self.scaDevice = scaDevice
        }
    }
}

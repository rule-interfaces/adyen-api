import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Device: Hashable, Sendable, JSON.Coded {
        @Named("deviceId")
        public var deviceId: String?
        @Named("formFactor")
        public var formFactor: String?
        @Named("osName")
        public var osName: String?

        public init(deviceId: String? = nil, formFactor: String? = nil, osName: String? = nil) {
            self.deviceId = deviceId
            self.formFactor = formFactor
            self.osName = osName
        }
    }
}

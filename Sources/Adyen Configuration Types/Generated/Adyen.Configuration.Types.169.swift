import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceInfo: Hashable, Sendable, JSON.Coded {
        @Named("formFactor")
        public var formFactor: String?
        @Named("osName")
        public var osName: String?
        public var phone: Adyen.Configuration.PhoneInfo?

        public init(formFactor: String? = nil, osName: String? = nil, phone: Adyen.Configuration.PhoneInfo? = nil) {
            self.formFactor = formFactor
            self.osName = osName
            self.phone = phone
        }
    }
}

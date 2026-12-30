import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var mandate: Adyen.Webhooks.Configuration.Mandate?

        public init(balancePlatform: String? = nil, mandate: Adyen.Webhooks.Configuration.Mandate? = nil) {
            self.balancePlatform = balancePlatform
            self.mandate = mandate
        }
    }
}

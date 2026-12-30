import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VippsInfo: Hashable, Sendable, JSON.Coded {
        public var logo: String
        @Named("subscriptionCancelUrl")
        public var subscriptionCancelUrl: String?

        public init(logo: String, subscriptionCancelUrl: String? = nil) {
            self.logo = logo
            self.subscriptionCancelUrl = subscriptionCancelUrl
        }
    }
}

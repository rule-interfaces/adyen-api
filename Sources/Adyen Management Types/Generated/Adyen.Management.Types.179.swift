import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationUrl: Hashable, Sendable, JSON.Coded {
        @Named("localUrls")
        public var localUrls: [Adyen.Management.Url]?
        @Named("publicUrls")
        public var publicUrls: [Adyen.Management.Url]?

        public init(localUrls: [Adyen.Management.Url]? = nil, publicUrls: [Adyen.Management.Url]? = nil) {
            self.localUrls = localUrls
            self.publicUrls = publicUrls
        }
    }
}

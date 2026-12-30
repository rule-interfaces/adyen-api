import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventUrl: Hashable, Sendable, JSON.Coded {
        @Named("eventLocalUrls")
        public var eventLocalUrls: [Adyen.Management.Url]?
        @Named("eventPublicUrls")
        public var eventPublicUrls: [Adyen.Management.Url]?

        public init(eventLocalUrls: [Adyen.Management.Url]? = nil, eventPublicUrls: [Adyen.Management.Url]? = nil) {
            self.eventLocalUrls = eventLocalUrls
            self.eventPublicUrls = eventPublicUrls
        }
    }
}

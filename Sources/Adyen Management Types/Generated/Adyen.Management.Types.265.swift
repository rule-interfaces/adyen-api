import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NonprofitCause: Hashable, Sendable, JSON.Coded {
        @Named("bannerUrl")
        public var bannerUrl: String
        public var description: String
        public var locales: [String]
        public var name: String
        public var id: String?

        public init(bannerUrl: String, description: String, locales: [String], name: String, id: String? = nil) {
            self.bannerUrl = bannerUrl
            self.description = description
            self.locales = locales
            self.name = name
            self.id = id
        }
    }
}

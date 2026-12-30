import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRegisteredDevicesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Configuration.Device]?
        @Named("itemsTotal")
        public var itemsTotal: Int32?
        public var link: Adyen.Configuration.Link?
        @Named("pagesTotal")
        public var pagesTotal: Int32?

        public init(data: [Adyen.Configuration.Device]? = nil, itemsTotal: Int32? = nil, link: Adyen.Configuration.Link? = nil, pagesTotal: Int32? = nil) {
            self.data = data
            self.itemsTotal = itemsTotal
            self.link = link
            self.pagesTotal = pagesTotal
        }
    }
}

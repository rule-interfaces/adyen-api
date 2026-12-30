import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Company: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Adyen.Management.CompanyLinks?
        @Named("dataCenters")
        public var dataCenters: [Adyen.Management.DataCenter]?
        public var description: String?
        public var id: String?
        public var name: String?
        public var reference: String?
        public var status: String?

        public init(
            links: Adyen.Management.CompanyLinks? = nil,
            dataCenters: [Adyen.Management.DataCenter]? = nil,
            description: String? = nil,
            id: String? = nil,
            name: String? = nil,
            reference: String? = nil,
            status: String? = nil
        ) {
            self.links = links
            self.dataCenters = dataCenters
            self.description = description
            self.id = id
            self.name = name
            self.reference = reference
            self.status = status
        }
    }
}

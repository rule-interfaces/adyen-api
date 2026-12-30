import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalProduct: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        @Named("itemsIncluded")
        public var itemsIncluded: [String]?
        public var name: String?
        public var price: Adyen.Management.TerminalProductPrice?

        public init(description: String? = nil, id: String? = nil, itemsIncluded: [String]? = nil, name: String? = nil, price: Adyen.Management.TerminalProductPrice? = nil) {
            self.description = description
            self.id = id
            self.itemsIncluded = itemsIncluded
            self.name = name
            self.price = price
        }
    }
}

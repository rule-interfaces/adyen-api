import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebData: Hashable, Sendable, JSON.Coded {
        @Named("webAddress")
        public var webAddress: String?
        @Named("webAddressId")
        public var webAddressId: String?

        public init(webAddress: String? = nil, webAddressId: String? = nil) {
            self.webAddress = webAddress
            self.webAddressId = webAddressId
        }
    }
}

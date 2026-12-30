import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AncvResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("shopId")
        public var shopId: String?

        public init(shopId: String? = nil) {
            self.shopId = shopId
        }
    }
}

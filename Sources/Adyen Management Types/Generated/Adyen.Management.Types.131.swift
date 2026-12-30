import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashAppUpdateInfo: Hashable, Sendable, JSON.Coded {
        @Named("logoUrl")
        public var logoUrl: String?
        @Named("merchantName")
        public var merchantName: String?

        public init(logoUrl: String? = nil, merchantName: String? = nil) {
            self.logoUrl = logoUrl
            self.merchantName = merchantName
        }
    }
}

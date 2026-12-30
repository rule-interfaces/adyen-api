import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Opi: Hashable, Sendable, JSON.Coded {
        @Named("enablePayAtTable")
        public var enablePayAtTable: Bool?
        @Named("payAtTableStoreNumber")
        public var payAtTableStoreNumber: String?
        @Named("payAtTableURL")
        public var payAtTableUrl: String?

        public init(enablePayAtTable: Bool? = nil, payAtTableStoreNumber: String? = nil, payAtTableUrl: String? = nil) {
            self.enablePayAtTable = enablePayAtTable
            self.payAtTableStoreNumber = payAtTableStoreNumber
            self.payAtTableUrl = payAtTableUrl
        }
    }
}

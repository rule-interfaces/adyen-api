import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardholderReceipt: Hashable, Sendable, JSON.Coded {
        @Named("headerForAuthorizedReceipt")
        public var headerForAuthorizedReceipt: String?

        public init(headerForAuthorizedReceipt: String? = nil) {
            self.headerForAuthorizedReceipt = headerForAuthorizedReceipt
        }
    }
}

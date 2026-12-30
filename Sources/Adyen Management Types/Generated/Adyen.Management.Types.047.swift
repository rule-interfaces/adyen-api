import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TapToPay: Hashable, Sendable, JSON.Coded {
        @Named("merchantDisplayName")
        public var merchantDisplayName: String?

        public init(merchantDisplayName: String? = nil) {
            self.merchantDisplayName = merchantDisplayName
        }
    }
}

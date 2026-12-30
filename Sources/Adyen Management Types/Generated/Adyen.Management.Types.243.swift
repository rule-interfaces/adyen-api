import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SodexoResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("merchantContactPhone")
        public var merchantContactPhone: String?

        public init(merchantContactPhone: String? = nil) {
            self.merchantContactPhone = merchantContactPhone
        }
    }
}

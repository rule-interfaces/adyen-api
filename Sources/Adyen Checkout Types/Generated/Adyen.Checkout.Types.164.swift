import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckoutNetworkTokenOption: Hashable, Sendable, JSON.Coded {
        @Named("includeCryptogram")
        public var includeCryptogram: Bool?
        @Named("useNetworkToken")
        public var useNetworkToken: Bool?

        public init(includeCryptogram: Bool? = nil, useNetworkToken: Bool? = nil) {
            self.includeCryptogram = includeCryptogram
            self.useNetworkToken = useNetworkToken
        }
    }
}

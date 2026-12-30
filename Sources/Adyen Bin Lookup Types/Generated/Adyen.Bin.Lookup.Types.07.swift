import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Bin.Lookup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BinDetail: Hashable, Sendable, JSON.Coded {
        @Named("issuerCountry")
        public var issuerCountry: String?

        public init(issuerCountry: String? = nil) {
            self.issuerCountry = issuerCountry
        }
    }
}

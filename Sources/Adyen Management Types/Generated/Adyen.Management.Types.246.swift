import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SvsResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("authorisationMid")
        public var authorisationMid: String?
        @Named("currencyCode")
        public var currencyCode: String?

        public init(authorisationMid: String? = nil, currencyCode: String? = nil) {
            self.authorisationMid = authorisationMid
            self.currencyCode = currencyCode
        }
    }
}

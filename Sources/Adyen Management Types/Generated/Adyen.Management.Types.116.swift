import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SvsInfo: Hashable, Sendable, JSON.Coded {
        @Named("authorisationMid")
        public var authorisationMid: String
        @Named("currencyCode")
        public var currencyCode: String

        public init(authorisationMid: String, currencyCode: String) {
            self.authorisationMid = authorisationMid
            self.currencyCode = currencyCode
        }
    }
}

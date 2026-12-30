import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Test.Cards {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvsAddress: Hashable, Sendable, JSON.Coded {
        @Named("streetAddress")
        public var streetAddress: String
        public var zip: String?

        public init(streetAddress: String, zip: String? = nil) {
            self.streetAddress = streetAddress
            self.zip = zip
        }
    }
}

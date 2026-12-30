import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        @Named("legalEntityId")
        public var legalEntityId: String
        @Named("taxYears")
        public var taxYears: [Int32]

        public init(legalEntityId: String, taxYears: [Int32]) {
            self.legalEntityId = legalEntityId
            self.taxYears = taxYears
        }
    }
}

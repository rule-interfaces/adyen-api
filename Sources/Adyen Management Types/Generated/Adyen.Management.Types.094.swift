import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CarnetInfo: Hashable, Sendable, JSON.Coded {
        @Named("addMccAcronym")
        public var addMccAcronym: Bool?
        @Named("transactionDescription")
        public var transactionDescription: Adyen.Management.TransactionDescriptionInfo?

        public init(addMccAcronym: Bool? = nil, transactionDescription: Adyen.Management.TransactionDescriptionInfo? = nil) {
            self.addMccAcronym = addMccAcronym
            self.transactionDescription = transactionDescription
        }
    }
}

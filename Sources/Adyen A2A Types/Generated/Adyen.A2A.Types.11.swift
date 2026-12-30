import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.A2A {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Counterparty: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.A2A.AccountHolder
        @Named("accountIdentification")
        public var accountIdentification: Adyen.A2A.IbanAccountIdentification

        public init(accountHolder: Adyen.A2A.AccountHolder, accountIdentification: Adyen.A2A.IbanAccountIdentification) {
            self.accountHolder = accountHolder
            self.accountIdentification = accountIdentification
        }
    }
}

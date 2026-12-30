import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateBankAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Configuration.MandatePartyIdentification
        @Named("accountIdentification")
        public var accountIdentification: Adyen.Configuration.UKLocalMandateAccountIdentification

        public init(accountHolder: Adyen.Configuration.MandatePartyIdentification, accountIdentification: Adyen.Configuration.UKLocalMandateAccountIdentification) {
            self.accountHolder = accountHolder
            self.accountIdentification = accountIdentification
        }
    }
}

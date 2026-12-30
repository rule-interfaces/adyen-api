import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandateBankAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Configuration.MandatePartyIdentification
        @Named("accountIdentification")
        public var accountIdentification: Adyen.Webhooks.Configuration.UKLocalMandateAccountIdentification

        public init(accountHolder: Adyen.Webhooks.Configuration.MandatePartyIdentification, accountIdentification: Adyen.Webhooks.Configuration.UKLocalMandateAccountIdentification) {
            self.accountHolder = accountHolder
            self.accountIdentification = accountIdentification
        }
    }
}

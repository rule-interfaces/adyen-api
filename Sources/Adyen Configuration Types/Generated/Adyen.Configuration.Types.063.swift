import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Counterparty: Hashable, Sendable, JSON.Coded {
        @Named("bankAccount")
        public var bankAccount: Adyen.Configuration.BankAccount?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(bankAccount: Adyen.Configuration.BankAccount? = nil, transferInstrumentId: String? = nil) {
            self.bankAccount = bankAccount
            self.transferInstrumentId = transferInstrumentId
        }
    }
}

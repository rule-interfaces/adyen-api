import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CashOut: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Transfers.Amount
        public var id: String
        @Named("instructingBalanceAccountId")
        public var instructingBalanceAccountId: String
        public var transfers: [Adyen.Transfers.CashOutTransfer]
        public var counterparty: Adyen.Transfers.CashOutInfoCounterparty?
        public var description: String?
        public var fee: Adyen.Transfers.Fee?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(
            amount: Adyen.Transfers.Amount,
            id: String,
            instructingBalanceAccountId: String,
            transfers: [Adyen.Transfers.CashOutTransfer],
            counterparty: Adyen.Transfers.CashOutInfoCounterparty? = nil,
            description: String? = nil,
            fee: Adyen.Transfers.Fee? = nil,
            referenceForBeneficiary: String? = nil,
            transferInstrumentId: String? = nil
        ) {
            self.amount = amount
            self.id = id
            self.instructingBalanceAccountId = instructingBalanceAccountId
            self.transfers = transfers
            self.counterparty = counterparty
            self.description = description
            self.fee = fee
            self.referenceForBeneficiary = referenceForBeneficiary
            self.transferInstrumentId = transferInstrumentId
        }
    }
}

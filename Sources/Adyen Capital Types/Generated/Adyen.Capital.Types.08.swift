import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Disbursement: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        public var amount: Adyen.Capital.Amount
        @Named("balanceAccountId")
        public var balanceAccountId: String
        public var balances: Adyen.Capital.Balance
        public var fee: Adyen.Capital.Fee
        @Named("grantId")
        public var grantId: String
        public var id: String
        public var repayment: Adyen.Capital.DisbursementRepayment
        @Named("fundsCollections")
        public var fundsCollections: [Adyen.Capital.FundsCollection]?

        public init(
            accountHolderId: String,
            amount: Adyen.Capital.Amount,
            balanceAccountId: String,
            balances: Adyen.Capital.Balance,
            fee: Adyen.Capital.Fee,
            grantId: String,
            id: String,
            repayment: Adyen.Capital.DisbursementRepayment,
            fundsCollections: [Adyen.Capital.FundsCollection]? = nil
        ) {
            self.accountHolderId = accountHolderId
            self.amount = amount
            self.balanceAccountId = balanceAccountId
            self.balances = balances
            self.fee = fee
            self.grantId = grantId
            self.id = id
            self.repayment = repayment
            self.fundsCollections = fundsCollections
        }
    }
}

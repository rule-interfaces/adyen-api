import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankAccountDetails: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("accountNumber")
        public var accountNumber: String?
        @Named("accountType")
        public var accountType: String?
        @Named("branchNumber")
        public var branchNumber: String?
        @Named("formFactor")
        public var formFactor: String?
        public var iban: String?
        @Named("routingNumber")
        public var routingNumber: String?
        @Named("sortCode")
        public var sortCode: String?

        public init(
            type: String,
            accountNumber: String? = nil,
            accountType: String? = nil,
            branchNumber: String? = nil,
            formFactor: String? = nil,
            iban: String? = nil,
            routingNumber: String? = nil,
            sortCode: String? = nil
        ) {
            self.type = type
            self.accountNumber = accountNumber
            self.accountType = accountType
            self.branchNumber = branchNumber
            self.formFactor = formFactor
            self.iban = iban
            self.routingNumber = routingNumber
            self.sortCode = sortCode
        }
    }
}

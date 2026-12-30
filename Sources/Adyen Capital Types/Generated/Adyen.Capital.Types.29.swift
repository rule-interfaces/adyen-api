import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BRLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bankCode")
        public var bankCode: String
        @Named("branchNumber")
        public var branchNumber: String
        public var ispb: String?

        public init(type: String, accountNumber: String, bankCode: String, branchNumber: String, ispb: String? = nil) {
            self.type = type
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchNumber = branchNumber
            self.ispb = ispb
        }
    }
}

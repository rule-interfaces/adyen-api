import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapitalGrant: Hashable, Sendable, JSON.Coded {
        public var balances: Adyen.Transfers.CapitalBalance
        @Named("grantAccountId")
        public var grantAccountId: String
        @Named("grantOfferId")
        public var grantOfferId: String
        public var id: String
        public var status: Adyen.Transfers.CapitalGrant.Status
        public var amount: Adyen.Transfers.Amount?
        public var counterparty: Adyen.Transfers.GrantCounterparty?
        public var fee: Adyen.Transfers.Fee?
        public var repayment: Adyen.Transfers.Repayment?

        public init(
            balances: Adyen.Transfers.CapitalBalance,
            grantAccountId: String,
            grantOfferId: String,
            id: String,
            status: Adyen.Transfers.CapitalGrant.Status,
            amount: Adyen.Transfers.Amount? = nil,
            counterparty: Adyen.Transfers.GrantCounterparty? = nil,
            fee: Adyen.Transfers.Fee? = nil,
            repayment: Adyen.Transfers.Repayment? = nil
        ) {
            self.balances = balances
            self.grantAccountId = grantAccountId
            self.grantOfferId = grantOfferId
            self.id = id
            self.status = status
            self.amount = amount
            self.counterparty = counterparty
            self.fee = fee
            self.repayment = repayment
        }
    }
}

extension Adyen.Transfers.CapitalGrant.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "Active": .active
            case "Repaid": .repaid
            case "Failed": .failed
            case "WrittenOff": .writtenOff
            case "Revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .active: "Active"
        case .repaid: "Repaid"
        case .failed: "Failed"
        case .writtenOff: "WrittenOff"
        case .revoked: "Revoked"
        case .other(let value): value
        }
    }
}

extension Adyen.Transfers.CapitalGrant {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case repaid
        case failed
        case writtenOff
        case revoked
        case other(String)
    }
}

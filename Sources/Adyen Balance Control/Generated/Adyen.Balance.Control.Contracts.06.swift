public import Adyen_Balance_Control_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenBalanceControlContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BalanceTransfers: BalanceTransfers.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AdyenBalanceControlContracts.API.BalanceTransfers.Request.Create) async throws(Adyen.Balance.Control.Failure) -> Adyen.Balance.Control.BalanceTransferResponse
        }
    }
}

extension AdyenBalanceControlContracts.API.BalanceTransfers: HTTP.Interface {}

extension AdyenBalanceControlContracts.API.BalanceTransfers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "balance-control/api/v2/balanceTransfers"
        HTTP.Body.json(AdyenBalanceControlContracts.API.BalanceTransfers.Request.Create.self)
    }
}

extension AdyenBalanceControlContracts.API.BalanceTransfers {
    public enum Request {}
}

extension AdyenBalanceControlContracts.API.BalanceTransfers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Balance.Control.Amount
        @Named("fromMerchant")
        public var fromMerchant: String
        @Named("toMerchant")
        public var toMerchant: String
        public var type: AdyenBalanceControlContracts.API.BalanceTransfers.Request.Create.TypeValue
        public var reference: String?

        public init(
            amount: Adyen.Balance.Control.Amount,
            fromMerchant: String,
            toMerchant: String,
            type: AdyenBalanceControlContracts.API.BalanceTransfers.Request.Create.TypeValue,
            reference: String? = nil
        ) {
            self.amount = amount
            self.fromMerchant = fromMerchant
            self.toMerchant = toMerchant
            self.type = type
            self.reference = reference
        }
    }
}

extension AdyenBalanceControlContracts.API.BalanceTransfers.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tax": .tax
            case "fee": .fee
            case "terminalSale": .terminalSale
            case "credit": .credit
            case "debit": .debit
            case "adjustment": .adjustment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tax: "tax"
        case .fee: "fee"
        case .terminalSale: "terminalSale"
        case .credit: "credit"
        case .debit: "debit"
        case .adjustment: "adjustment"
        case .other(let value): value
        }
    }
}

extension AdyenBalanceControlContracts.API.BalanceTransfers.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tax
        case fee
        case terminalSale
        case credit
        case debit
        case adjustment
        case other(String)
    }
}

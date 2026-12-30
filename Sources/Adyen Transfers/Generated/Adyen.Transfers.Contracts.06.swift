public import Adyen_Transfers_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenTransfersContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cashouts: Cashouts.Interface, Sendable {
        public protocol Interface {
            func create(_ request: AdyenTransfersContracts.API.Cashouts.Request.Create) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.CashOut
        }
    }
}

extension AdyenTransfersContracts.API.Cashouts: HTTP.Interface {}

extension AdyenTransfersContracts.API.Cashouts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "btl/v4/cashouts"
        HTTP.Body.json(AdyenTransfersContracts.API.Cashouts.Request.Create.self)
    }
}

extension AdyenTransfersContracts.API.Cashouts {
    public enum Request {}
}

extension AdyenTransfersContracts.API.Cashouts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Transfers.Amount
        @Named("instructingBalanceAccountId")
        public var instructingBalanceAccountId: String
        public var counterparty: Adyen.Transfers.CashOutInfoCounterparty?
        public var description: String?
        public var fee: Adyen.Transfers.Fee?
        public var id: String?
        @Named("referenceForBeneficiary")
        public var referenceForBeneficiary: String?
        @Named("transferInstrumentId")
        public var transferInstrumentId: String?

        public init(
            amount: Adyen.Transfers.Amount,
            instructingBalanceAccountId: String,
            counterparty: Adyen.Transfers.CashOutInfoCounterparty? = nil,
            description: String? = nil,
            fee: Adyen.Transfers.Fee? = nil,
            id: String? = nil,
            referenceForBeneficiary: String? = nil,
            transferInstrumentId: String? = nil
        ) {
            self.amount = amount
            self.instructingBalanceAccountId = instructingBalanceAccountId
            self.counterparty = counterparty
            self.description = description
            self.fee = fee
            self.id = id
            self.referenceForBeneficiary = referenceForBeneficiary
            self.transferInstrumentId = transferInstrumentId
        }
    }
}

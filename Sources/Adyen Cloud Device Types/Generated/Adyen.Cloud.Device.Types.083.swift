import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionTotals: Hashable, Sendable, JSON.Coded {
        @Named("PaymentInstrumentType")
        public var paymentInstrumentType: Adyen.Cloud.Device.TransactionTotals.PaymentInstrumentType
        @Named("AcquirerID")
        public var acquirerId: String?
        @Named("HostReconciliationID")
        public var hostReconciliationId: String?
        @Named("CardBrand")
        public var cardBrand: String?
        @Named("POIID")
        public var poiid: String?
        @Named("SaleID")
        public var saleId: String?
        @Named("OperatorID")
        public var operatorId: String?
        @Named("ShiftNumber")
        public var shiftNumber: String?
        @Named("TotalsGroupID")
        public var totalsGroupId: String?
        @Named("PaymentCurrency")
        public var paymentCurrency: String?
        @Named("PaymentTotals")
        public var paymentTotals: [Adyen.Cloud.Device.PaymentTotals]?

        public init(
            paymentInstrumentType: Adyen.Cloud.Device.TransactionTotals.PaymentInstrumentType,
            acquirerId: String? = nil,
            hostReconciliationId: String? = nil,
            cardBrand: String? = nil,
            poiid: String? = nil,
            saleId: String? = nil,
            operatorId: String? = nil,
            shiftNumber: String? = nil,
            totalsGroupId: String? = nil,
            paymentCurrency: String? = nil,
            paymentTotals: [Adyen.Cloud.Device.PaymentTotals]? = nil
        ) {
            self.paymentInstrumentType = paymentInstrumentType
            self.acquirerId = acquirerId
            self.hostReconciliationId = hostReconciliationId
            self.cardBrand = cardBrand
            self.poiid = poiid
            self.saleId = saleId
            self.operatorId = operatorId
            self.shiftNumber = shiftNumber
            self.totalsGroupId = totalsGroupId
            self.paymentCurrency = paymentCurrency
            self.paymentTotals = paymentTotals
        }
    }
}

extension Adyen.Cloud.Device.TransactionTotals.PaymentInstrumentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Card": .card
            case "Check": .check
            case "Mobile": .mobile
            case "StoredValue": .storedValue
            case "Cash": .cash
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "Card"
        case .check: "Check"
        case .mobile: "Mobile"
        case .storedValue: "StoredValue"
        case .cash: "Cash"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.TransactionTotals {
    public enum PaymentInstrumentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case check
        case mobile
        case storedValue
        case cash
        case other(String)
    }
}

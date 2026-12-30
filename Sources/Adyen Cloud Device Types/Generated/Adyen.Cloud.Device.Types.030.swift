import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentAccountReq: Hashable, Sendable, JSON.Coded {
        @Named("AccountType")
        public var accountType: Adyen.Cloud.Device.PaymentAccountReq.AccountType?
        @Named("CardAcquisitionReference")
        public var cardAcquisitionReference: Adyen.Cloud.Device.TransactionIDType?
        @Named("PaymentInstrumentData")
        public var paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData?

        @inline(never)
        public init(
            accountType: Adyen.Cloud.Device.PaymentAccountReq.AccountType? = nil,
            cardAcquisitionReference: Adyen.Cloud.Device.TransactionIDType? = nil,
            paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData? = nil
        ) {
            self.accountType = accountType
            self.cardAcquisitionReference = cardAcquisitionReference
            self.paymentInstrumentData = paymentInstrumentData
        }
    }
}

extension Adyen.Cloud.Device.PaymentAccountReq.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Default": .`default`
            case "Savings": .savings
            case "Checking": .checking
            case "CreditCard": .creditCard
            case "Universal": .universal
            case "Investment": .investment
            case "CardTotals": .cardTotals
            case "EpurseCard": .epurseCard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "Default"
        case .savings: "Savings"
        case .checking: "Checking"
        case .creditCard: "CreditCard"
        case .universal: "Universal"
        case .investment: "Investment"
        case .cardTotals: "CardTotals"
        case .epurseCard: "EpurseCard"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.PaymentAccountReq {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case savings
        case checking
        case creditCard
        case universal
        case investment
        case cardTotals
        case epurseCard
        case other(String)
    }
}

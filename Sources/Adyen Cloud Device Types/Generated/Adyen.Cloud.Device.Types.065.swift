import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstrumentData: Hashable, Sendable, JSON.Coded {
        @Named("PaymentInstrumentType")
        public var paymentInstrumentType: Adyen.Cloud.Device.PaymentInstrumentData.PaymentInstrumentType
        @Named("ProtectedCardData")
        public var protectedCardData: IETF.RFC.`4648`.Base64.Bytes?
        @Named("CardData")
        public var cardData: Adyen.Cloud.Device.CardData?
        @Named("CheckData")
        public var checkData: Adyen.Cloud.Device.CheckData?
        @Named("MobileData")
        public var mobileData: Adyen.Cloud.Device.MobileData?
        @Named("StoredValueAccountID")
        public var storedValueAccountId: Adyen.Cloud.Device.StoredValueAccountID?

        @inline(never)
        public init(
            paymentInstrumentType: Adyen.Cloud.Device.PaymentInstrumentData.PaymentInstrumentType,
            protectedCardData: IETF.RFC.`4648`.Base64.Bytes? = nil,
            cardData: Adyen.Cloud.Device.CardData? = nil,
            checkData: Adyen.Cloud.Device.CheckData? = nil,
            mobileData: Adyen.Cloud.Device.MobileData? = nil,
            storedValueAccountId: Adyen.Cloud.Device.StoredValueAccountID? = nil
        ) {
            self.paymentInstrumentType = paymentInstrumentType
            self.protectedCardData = protectedCardData
            self.cardData = cardData
            self.checkData = checkData
            self.mobileData = mobileData
            self.storedValueAccountId = storedValueAccountId
        }
    }
}

extension Adyen.Cloud.Device.PaymentInstrumentData.PaymentInstrumentType {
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

extension Adyen.Cloud.Device.PaymentInstrumentData {
    public enum PaymentInstrumentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case check
        case mobile
        case storedValue
        case cash
        case other(String)
    }
}

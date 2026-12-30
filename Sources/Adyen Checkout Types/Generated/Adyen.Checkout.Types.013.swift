public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantRiskIndicator: Hashable, Sendable, JSON.Coded {
        @Named("addressMatch")
        public var addressMatch: Bool?
        @Named("deliveryAddressIndicator")
        public var deliveryAddressIndicator: Adyen.Checkout.MerchantRiskIndicator.DeliveryAddressIndicator?
        @Named("deliveryEmail")
        public var deliveryEmail: String?
        @Named("deliveryEmailAddress")
        public var deliveryEmailAddress: String?
        @Named("deliveryTimeframe")
        public var deliveryTimeframe: Adyen.Checkout.MerchantRiskIndicator.DeliveryTimeframe?
        @Named("giftCardAmount")
        public var giftCardAmount: Adyen.Checkout.Amount?
        @Named("giftCardCount")
        public var giftCardCount: Int32?
        @Named("giftCardCurr")
        public var giftCardCurr: String?
        @Named("preOrderDate")
        public var preOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("preOrderPurchase")
        public var preOrderPurchase: Bool?
        @Named("preOrderPurchaseInd")
        public var preOrderPurchaseInd: String?
        @Named("reorderItems")
        public var reorderItems: Bool?
        @Named("reorderItemsInd")
        public var reorderItemsInd: String?
        @Named("shipIndicator")
        public var shipIndicator: String?

        public init(
            addressMatch: Bool? = nil,
            deliveryAddressIndicator: Adyen.Checkout.MerchantRiskIndicator.DeliveryAddressIndicator? = nil,
            deliveryEmail: String? = nil,
            deliveryEmailAddress: String? = nil,
            deliveryTimeframe: Adyen.Checkout.MerchantRiskIndicator.DeliveryTimeframe? = nil,
            giftCardAmount: Adyen.Checkout.Amount? = nil,
            giftCardCount: Int32? = nil,
            giftCardCurr: String? = nil,
            preOrderDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            preOrderPurchase: Bool? = nil,
            preOrderPurchaseInd: String? = nil,
            reorderItems: Bool? = nil,
            reorderItemsInd: String? = nil,
            shipIndicator: String? = nil
        ) {
            self.addressMatch = addressMatch
            self.deliveryAddressIndicator = deliveryAddressIndicator
            self.deliveryEmail = deliveryEmail
            self.deliveryEmailAddress = deliveryEmailAddress
            self.deliveryTimeframe = deliveryTimeframe
            self.giftCardAmount = giftCardAmount
            self.giftCardCount = giftCardCount
            self.giftCardCurr = giftCardCurr
            self.preOrderDate = preOrderDate
            self.preOrderPurchase = preOrderPurchase
            self.preOrderPurchaseInd = preOrderPurchaseInd
            self.reorderItems = reorderItems
            self.reorderItemsInd = reorderItemsInd
            self.shipIndicator = shipIndicator
        }
    }
}

extension Adyen.Checkout.MerchantRiskIndicator.DeliveryAddressIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "shipToBillingAddress": .shipToBillingAddress
            case "shipToVerifiedAddress": .shipToVerifiedAddress
            case "shipToNewAddress": .shipToNewAddress
            case "shipToStore": .shipToStore
            case "digitalGoods": .digitalGoods
            case "goodsNotShipped": .goodsNotShipped
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shipToBillingAddress: "shipToBillingAddress"
        case .shipToVerifiedAddress: "shipToVerifiedAddress"
        case .shipToNewAddress: "shipToNewAddress"
        case .shipToStore: "shipToStore"
        case .digitalGoods: "digitalGoods"
        case .goodsNotShipped: "goodsNotShipped"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Checkout.MerchantRiskIndicator.DeliveryTimeframe {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "electronicDelivery": .electronicDelivery
            case "sameDayShipping": .sameDayShipping
            case "overnightShipping": .overnightShipping
            case "twoOrMoreDaysShipping": .twoOrMoreDaysShipping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .electronicDelivery: "electronicDelivery"
        case .sameDayShipping: "sameDayShipping"
        case .overnightShipping: "overnightShipping"
        case .twoOrMoreDaysShipping: "twoOrMoreDaysShipping"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.MerchantRiskIndicator {
    public enum DeliveryAddressIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipToBillingAddress
        case shipToVerifiedAddress
        case shipToNewAddress
        case shipToStore
        case digitalGoods
        case goodsNotShipped
        case other
        case otherValue(String)
    }
}

extension Adyen.Checkout.MerchantRiskIndicator {
    public enum DeliveryTimeframe: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case electronicDelivery
        case sameDayShipping
        case overnightShipping
        case twoOrMoreDaysShipping
        case other(String)
    }
}

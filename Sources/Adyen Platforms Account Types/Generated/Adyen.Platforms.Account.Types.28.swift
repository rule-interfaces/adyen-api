import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoreDetail: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Platforms.Account.ViasAddress
        @Named("merchantAccount")
        public var merchantAccount: String
        @Named("merchantCategoryCode")
        public var merchantCategoryCode: String
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        public var logo: String?
        @Named("merchantHouseNumber")
        public var merchantHouseNumber: String?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber?
        @Named("shopperInteraction")
        public var shopperInteraction: Adyen.Platforms.Account.StoreDetail.ShopperInteraction?
        @Named("splitConfigurationUUID")
        public var splitConfigurationUuid: String?
        public var status: Adyen.Platforms.Account.StoreDetail.Status?
        public var store: String?
        @Named("storeName")
        public var storeName: String?
        @Named("storeReference")
        public var storeReference: String?
        @Named("virtualAccount")
        public var virtualAccount: String?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Platforms.Account.ViasAddress,
            merchantAccount: String,
            merchantCategoryCode: String,
            fullPhoneNumber: String? = nil,
            logo: String? = nil,
            merchantHouseNumber: String? = nil,
            phoneNumber: Adyen.Platforms.Account.ViasPhoneNumber? = nil,
            shopperInteraction: Adyen.Platforms.Account.StoreDetail.ShopperInteraction? = nil,
            splitConfigurationUuid: String? = nil,
            status: Adyen.Platforms.Account.StoreDetail.Status? = nil,
            store: String? = nil,
            storeName: String? = nil,
            storeReference: String? = nil,
            virtualAccount: String? = nil,
            webAddress: String? = nil
        ) {
            self.address = address
            self.merchantAccount = merchantAccount
            self.merchantCategoryCode = merchantCategoryCode
            self.fullPhoneNumber = fullPhoneNumber
            self.logo = logo
            self.merchantHouseNumber = merchantHouseNumber
            self.phoneNumber = phoneNumber
            self.shopperInteraction = shopperInteraction
            self.splitConfigurationUuid = splitConfigurationUuid
            self.status = status
            self.store = store
            self.storeName = storeName
            self.storeReference = storeReference
            self.virtualAccount = virtualAccount
            self.webAddress = webAddress
        }
    }
}

extension Adyen.Platforms.Account.StoreDetail.ShopperInteraction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ecommerce": .ecommerce
            case "POS": .pos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecommerce: "Ecommerce"
        case .pos: "POS"
        case .other(let value): value
        }
    }
}

extension Adyen.Platforms.Account.StoreDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Closed": .closed
            case "Inactive": .inactive
            case "InactiveWithModifications": .inactiveWithModifications
            case "Pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .closed: "Closed"
        case .inactive: "Inactive"
        case .inactiveWithModifications: "InactiveWithModifications"
        case .pending: "Pending"
        case .other(let value): value
        }
    }
}

extension Adyen.Platforms.Account.StoreDetail {
    public enum ShopperInteraction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecommerce
        case pos
        case other(String)
    }
}

extension Adyen.Platforms.Account.StoreDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case inactiveWithModifications
        case pending
        case other(String)
    }
}

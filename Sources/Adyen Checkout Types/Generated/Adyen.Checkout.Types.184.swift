public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lodging: Hashable, Sendable, JSON.Coded {
        @Named("checkInDate")
        public var checkInDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("checkOutDate")
        public var checkOutDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("customerServicePhoneNumber")
        public var customerServicePhoneNumber: String?
        @Named("fireSafetyCompliance")
        public var fireSafetyCompliance: Bool?
        public var folio: Adyen.Checkout.Folio?
        @Named("foodBeverageCharges")
        public var foodBeverageCharges: Int64?
        @Named("lodgingChargeType")
        public var lodgingChargeType: Adyen.Checkout.Lodging.LodgingChargeType?
        @Named("noShow")
        public var noShow: Bool?
        @Named("prepaidExpenses")
        public var prepaidExpenses: Int64?
        @Named("propertyPhoneNumber")
        public var propertyPhoneNumber: String?
        @Named("renterName")
        public var renterName: String?
        public var rooms: [Adyen.Checkout.Room]?
        @Named("totalRoomTax")
        public var totalRoomTax: Int64?
        @Named("totalTax")
        public var totalTax: Int64?

        public init(
            checkInDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            checkOutDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            customerServicePhoneNumber: String? = nil,
            fireSafetyCompliance: Bool? = nil,
            folio: Adyen.Checkout.Folio? = nil,
            foodBeverageCharges: Int64? = nil,
            lodgingChargeType: Adyen.Checkout.Lodging.LodgingChargeType? = nil,
            noShow: Bool? = nil,
            prepaidExpenses: Int64? = nil,
            propertyPhoneNumber: String? = nil,
            renterName: String? = nil,
            rooms: [Adyen.Checkout.Room]? = nil,
            totalRoomTax: Int64? = nil,
            totalTax: Int64? = nil
        ) {
            self.checkInDate = checkInDate
            self.checkOutDate = checkOutDate
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.fireSafetyCompliance = fireSafetyCompliance
            self.folio = folio
            self.foodBeverageCharges = foodBeverageCharges
            self.lodgingChargeType = lodgingChargeType
            self.noShow = noShow
            self.prepaidExpenses = prepaidExpenses
            self.propertyPhoneNumber = propertyPhoneNumber
            self.renterName = renterName
            self.rooms = rooms
            self.totalRoomTax = totalRoomTax
            self.totalTax = totalTax
        }
    }
}

extension Adyen.Checkout.Lodging.LodgingChargeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "advanceDeposit": .advanceDeposit
            case "noShow": .noShow
            case "stay": .stay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .advanceDeposit: "advanceDeposit"
        case .noShow: "noShow"
        case .stay: "stay"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.Lodging {
    public enum LodgingChargeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case advanceDeposit
        case noShow
        case stay
        case other(String)
    }
}

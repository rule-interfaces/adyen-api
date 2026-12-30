import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CarRental: Hashable, Sendable, JSON.Coded {
        @Named("renterName")
        public var renterName: String
        @Named("customerServicePhoneNumber")
        public var customerServicePhoneNumber: String?
        @Named("noShow")
        public var noShow: Bool?
        @Named("pickupInfo")
        public var pickupInfo: Adyen.Checkout.PickupInfo?
        @Named("rateType")
        public var rateType: Adyen.Checkout.CarRental.RateType?
        @Named("rentalAgreementNumber")
        public var rentalAgreementNumber: String?
        @Named("rentalClassId")
        public var rentalClassId: String?
        @Named("rentalDays")
        public var rentalDays: Int32?
        @Named("rentalRate")
        public var rentalRate: Int64?
        @Named("rentalSurcharges")
        public var rentalSurcharges: Adyen.Checkout.RentalSurcharges?
        @Named("returnInfo")
        public var returnInfo: Adyen.Checkout.ReturnInfo?
        @Named("taxExempt")
        public var taxExempt: Bool?

        public init(
            renterName: String,
            customerServicePhoneNumber: String? = nil,
            noShow: Bool? = nil,
            pickupInfo: Adyen.Checkout.PickupInfo? = nil,
            rateType: Adyen.Checkout.CarRental.RateType? = nil,
            rentalAgreementNumber: String? = nil,
            rentalClassId: String? = nil,
            rentalDays: Int32? = nil,
            rentalRate: Int64? = nil,
            rentalSurcharges: Adyen.Checkout.RentalSurcharges? = nil,
            returnInfo: Adyen.Checkout.ReturnInfo? = nil,
            taxExempt: Bool? = nil
        ) {
            self.renterName = renterName
            self.customerServicePhoneNumber = customerServicePhoneNumber
            self.noShow = noShow
            self.pickupInfo = pickupInfo
            self.rateType = rateType
            self.rentalAgreementNumber = rentalAgreementNumber
            self.rentalClassId = rentalClassId
            self.rentalDays = rentalDays
            self.rentalRate = rentalRate
            self.rentalSurcharges = rentalSurcharges
            self.returnInfo = returnInfo
            self.taxExempt = taxExempt
        }
    }
}

extension Adyen.Checkout.CarRental.RateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.CarRental {
    public enum RateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case other(String)
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Raise.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelledInfoUpdate: Hashable, Sendable, JSON.Coded {
        @Named("attemptedToReturn")
        public var attemptedToReturn: Bool?
        @Named("certificationGuaranteedReservation")
        public var certificationGuaranteedReservation: Adyen.Raise.Disputes.CancelledInfoUpdate.CertificationGuaranteedReservation?
        @Named("dateOfAttemptedReturn")
        public var dateOfAttemptedReturn: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateOfCancellation")
        public var dateOfCancellation: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateOfReturn")
        public var dateOfReturn: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateOfService")
        public var dateOfService: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateReturnReceived")
        public var dateReturnReceived: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("descriptionOfIssue")
        public var descriptionOfIssue: String?
        @Named("didCardholderCancelBeforeShipment")
        public var didCardholderCancelBeforeShipment: Bool?
        @Named("didCardholderReceiveGoods")
        public var didCardholderReceiveGoods: Bool?
        @Named("didCardholderReturn")
        public var didCardholderReturn: Bool?
        @Named("goodsOrServices")
        public var goodsOrServices: Adyen.Raise.Disputes.CancelledInfoUpdate.GoodsOrServices?
        @Named("lastExpectedDate")
        public var lastExpectedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("merchantRefuseAdvise")
        public var merchantRefuseAdvise: Adyen.Raise.Disputes.CancelledInfoUpdate.MerchantRefuseAdvise?
        @Named("returnMethod")
        public var returnMethod: Adyen.Raise.Disputes.CancelledInfoUpdate.ReturnMethod?
        @Named("serviceType")
        public var serviceType: Adyen.Raise.Disputes.CancelledInfoUpdate.ServiceType?
        @Named("shippingTrackingNumber")
        public var shippingTrackingNumber: String?
        @Named("timeshareDate")
        public var timeshareDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("wasCancellationPolicyProvided")
        public var wasCancellationPolicyProvided: Bool?
        @Named("whoCancelled")
        public var whoCancelled: Adyen.Raise.Disputes.CancelledInfoUpdate.WhoCancelled?

        public init(
            attemptedToReturn: Bool? = nil,
            certificationGuaranteedReservation: Adyen.Raise.Disputes.CancelledInfoUpdate.CertificationGuaranteedReservation? = nil,
            dateOfAttemptedReturn: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateOfCancellation: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateOfReturn: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateOfService: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateReturnReceived: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            descriptionOfIssue: String? = nil,
            didCardholderCancelBeforeShipment: Bool? = nil,
            didCardholderReceiveGoods: Bool? = nil,
            didCardholderReturn: Bool? = nil,
            goodsOrServices: Adyen.Raise.Disputes.CancelledInfoUpdate.GoodsOrServices? = nil,
            lastExpectedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            merchantRefuseAdvise: Adyen.Raise.Disputes.CancelledInfoUpdate.MerchantRefuseAdvise? = nil,
            returnMethod: Adyen.Raise.Disputes.CancelledInfoUpdate.ReturnMethod? = nil,
            serviceType: Adyen.Raise.Disputes.CancelledInfoUpdate.ServiceType? = nil,
            shippingTrackingNumber: String? = nil,
            timeshareDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            wasCancellationPolicyProvided: Bool? = nil,
            whoCancelled: Adyen.Raise.Disputes.CancelledInfoUpdate.WhoCancelled? = nil
        ) {
            self.attemptedToReturn = attemptedToReturn
            self.certificationGuaranteedReservation = certificationGuaranteedReservation
            self.dateOfAttemptedReturn = dateOfAttemptedReturn
            self.dateOfCancellation = dateOfCancellation
            self.dateOfReturn = dateOfReturn
            self.dateOfService = dateOfService
            self.dateReturnReceived = dateReturnReceived
            self.descriptionOfIssue = descriptionOfIssue
            self.didCardholderCancelBeforeShipment = didCardholderCancelBeforeShipment
            self.didCardholderReceiveGoods = didCardholderReceiveGoods
            self.didCardholderReturn = didCardholderReturn
            self.goodsOrServices = goodsOrServices
            self.lastExpectedDate = lastExpectedDate
            self.merchantRefuseAdvise = merchantRefuseAdvise
            self.returnMethod = returnMethod
            self.serviceType = serviceType
            self.shippingTrackingNumber = shippingTrackingNumber
            self.timeshareDate = timeshareDate
            self.wasCancellationPolicyProvided = wasCancellationPolicyProvided
            self.whoCancelled = whoCancelled
        }
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate.CertificationGuaranteedReservation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GR": .gr
            case "RC": .rc
            case "AR": .ar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gr: "GR"
        case .rc: "RC"
        case .ar: "AR"
        case .other(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate.GoodsOrServices {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "goods": .goods
            case "services": .services
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goods: "goods"
        case .services: "services"
        case .other(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate.MerchantRefuseAdvise {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MRRA": .mrra
            case "MRRM": .mrrm
            case "MICNRM": .micnrm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mrra: "MRRA"
        case .mrrm: "MRRM"
        case .micnrm: "MICNRM"
        case .other(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate.ReturnMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "faceToFace": .faceToFace
            case "fedEx": .fedEx
            case "dhl": .dhl
            case "ups": .ups
            case "postalService": .postalService
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .faceToFace: "faceToFace"
        case .fedEx: "fedEx"
        case .dhl: "dhl"
        case .ups: "ups"
        case .postalService: "postalService"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate.ServiceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timeshare": .timeshare
            case "guaranteedReservation": .guaranteedReservation
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timeshare: "timeshare"
        case .guaranteedReservation: "guaranteedReservation"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate.WhoCancelled {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "merchant": .merchant
            case "cardholder": .cardholder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchant: "merchant"
        case .cardholder: "cardholder"
        case .other(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate {
    public enum CertificationGuaranteedReservation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gr
        case rc
        case ar
        case other(String)
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate {
    public enum GoodsOrServices: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goods
        case services
        case other(String)
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate {
    public enum MerchantRefuseAdvise: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mrra
        case mrrm
        case micnrm
        case other(String)
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate {
    public enum ReturnMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case faceToFace
        case fedEx
        case dhl
        case ups
        case postalService
        case other
        case otherValue(String)
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate {
    public enum ServiceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timeshare
        case guaranteedReservation
        case other
        case otherValue(String)
    }
}

extension Adyen.Raise.Disputes.CancelledInfoUpdate {
    public enum WhoCancelled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case cardholder
        case other(String)
    }
}

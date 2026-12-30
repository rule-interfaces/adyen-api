public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Raise.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotAsDescribedInfoUpdate: Hashable, Sendable, JSON.Coded {
        @Named("attemptedToReturn")
        public var attemptedToReturn: Bool?
        @Named("dateAttemptedToReturn")
        public var dateAttemptedToReturn: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateOfCancellation")
        public var dateOfCancellation: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateOfFirstNegotiations")
        public var dateOfFirstNegotiations: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateOfReturn")
        public var dateOfReturn: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("dateReturnReceived")
        public var dateReturnReceived: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("descriptionOfIssue")
        public var descriptionOfIssue: String?
        @Named("didAttemptToResolve")
        public var didAttemptToResolve: Bool?
        @Named("didCardholderReturn")
        public var didCardholderReturn: Bool?
        @Named("didMerchantAcceptCancellation")
        public var didMerchantAcceptCancellation: Bool?
        @Named("disputeDueTo")
        public var disputeDueTo: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.DisputeDueTo?
        @Named("evidenceOfNegotiationsWithMerchant")
        public var evidenceOfNegotiationsWithMerchant: Bool?
        @Named("goodsOrServices")
        public var goodsOrServices: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.GoodsOrServices?
        @Named("isNonFiatOrNft")
        public var isNonFiatOrNft: Bool?
        @Named("lastExpectedDate")
        public var lastExpectedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("reasonMerchantRefused")
        public var reasonMerchantRefused: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.ReasonMerchantRefused?
        @Named("resolutionProhibitedByLaw")
        public var resolutionProhibitedByLaw: Bool?
        @Named("returnMethod")
        public var returnMethod: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.ReturnMethod?
        @Named("shippingTrackingNumber")
        public var shippingTrackingNumber: String?
        @Named("whoCancelled")
        public var whoCancelled: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.WhoCancelled?

        public init(
            attemptedToReturn: Bool? = nil,
            dateAttemptedToReturn: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateOfCancellation: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateOfFirstNegotiations: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateOfReturn: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateReturnReceived: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            descriptionOfIssue: String? = nil,
            didAttemptToResolve: Bool? = nil,
            didCardholderReturn: Bool? = nil,
            didMerchantAcceptCancellation: Bool? = nil,
            disputeDueTo: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.DisputeDueTo? = nil,
            evidenceOfNegotiationsWithMerchant: Bool? = nil,
            goodsOrServices: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.GoodsOrServices? = nil,
            isNonFiatOrNft: Bool? = nil,
            lastExpectedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            reasonMerchantRefused: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.ReasonMerchantRefused? = nil,
            resolutionProhibitedByLaw: Bool? = nil,
            returnMethod: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.ReturnMethod? = nil,
            shippingTrackingNumber: String? = nil,
            whoCancelled: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.WhoCancelled? = nil
        ) {
            self.attemptedToReturn = attemptedToReturn
            self.dateAttemptedToReturn = dateAttemptedToReturn
            self.dateOfCancellation = dateOfCancellation
            self.dateOfFirstNegotiations = dateOfFirstNegotiations
            self.dateOfReturn = dateOfReturn
            self.dateReturnReceived = dateReturnReceived
            self.descriptionOfIssue = descriptionOfIssue
            self.didAttemptToResolve = didAttemptToResolve
            self.didCardholderReturn = didCardholderReturn
            self.didMerchantAcceptCancellation = didMerchantAcceptCancellation
            self.disputeDueTo = disputeDueTo
            self.evidenceOfNegotiationsWithMerchant = evidenceOfNegotiationsWithMerchant
            self.goodsOrServices = goodsOrServices
            self.isNonFiatOrNft = isNonFiatOrNft
            self.lastExpectedDate = lastExpectedDate
            self.reasonMerchantRefused = reasonMerchantRefused
            self.resolutionProhibitedByLaw = resolutionProhibitedByLaw
            self.returnMethod = returnMethod
            self.shippingTrackingNumber = shippingTrackingNumber
            self.whoCancelled = whoCancelled
        }
    }
}

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.DisputeDueTo {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notAsDescribed": .notAsDescribed
            case "defectiveMerchandise": .defectiveMerchandise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notAsDescribed: "notAsDescribed"
        case .defectiveMerchandise: "defectiveMerchandise"
        case .other(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.GoodsOrServices {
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

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.ReasonMerchantRefused {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MRRA": .mrra
            case "MRRM": .mrrm
            case "MICNRM": .micnrm
            case "MNLER": .mnler
            case "MNPCIR": .mnpcir
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mrra: "MRRA"
        case .mrrm: "MRRM"
        case .micnrm: "MICNRM"
        case .mnler: "MNLER"
        case .mnpcir: "MNPCIR"
        case .other(let value): value
        }
    }
}

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.ReturnMethod {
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

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate.WhoCancelled {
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

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate {
    public enum DisputeDueTo: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notAsDescribed
        case defectiveMerchandise
        case other(String)
    }
}

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate {
    public enum GoodsOrServices: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goods
        case services
        case other(String)
    }
}

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate {
    public enum ReasonMerchantRefused: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mrra
        case mrrm
        case micnrm
        case mnler
        case mnpcir
        case other(String)
    }
}

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate {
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

extension Adyen.Raise.Disputes.NotAsDescribedInfoUpdate {
    public enum WhoCancelled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case cardholder
        case other(String)
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Raise.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchableNotDeliveredInfo: Hashable, Sendable, JSON.Coded {
        @Named("agreedDeliveryLocation")
        public var agreedDeliveryLocation: String?
        @Named("dateOfCancellation")
        public var dateOfCancellation: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("deliveredToWrongLocation")
        public var deliveredToWrongLocation: Bool?
        @Named("descriptionOfIssue")
        public var descriptionOfIssue: String?
        @Named("didCardholderReturn")
        public var didCardholderReturn: Bool?
        @Named("isDeliveryLate")
        public var isDeliveryLate: Bool?
        @Named("isMerchantBankrupt")
        public var isMerchantBankrupt: Bool?
        @Named("isNonFiatOrNft")
        public var isNonFiatOrNft: Bool?
        @Named("lastExpectedDate")
        public var lastExpectedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("whatWasNotDelivered")
        public var whatWasNotDelivered: Adyen.Raise.Disputes.PatchableNotDeliveredInfo.WhatWasNotDelivered?
        @Named("whoCancelled")
        public var whoCancelled: Adyen.Raise.Disputes.PatchableNotDeliveredInfo.WhoCancelled?

        public init(
            agreedDeliveryLocation: String? = nil,
            dateOfCancellation: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            deliveredToWrongLocation: Bool? = nil,
            descriptionOfIssue: String? = nil,
            didCardholderReturn: Bool? = nil,
            isDeliveryLate: Bool? = nil,
            isMerchantBankrupt: Bool? = nil,
            isNonFiatOrNft: Bool? = nil,
            lastExpectedDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            whatWasNotDelivered: Adyen.Raise.Disputes.PatchableNotDeliveredInfo.WhatWasNotDelivered? = nil,
            whoCancelled: Adyen.Raise.Disputes.PatchableNotDeliveredInfo.WhoCancelled? = nil
        ) {
            self.agreedDeliveryLocation = agreedDeliveryLocation
            self.dateOfCancellation = dateOfCancellation
            self.deliveredToWrongLocation = deliveredToWrongLocation
            self.descriptionOfIssue = descriptionOfIssue
            self.didCardholderReturn = didCardholderReturn
            self.isDeliveryLate = isDeliveryLate
            self.isMerchantBankrupt = isMerchantBankrupt
            self.isNonFiatOrNft = isNonFiatOrNft
            self.lastExpectedDate = lastExpectedDate
            self.whatWasNotDelivered = whatWasNotDelivered
            self.whoCancelled = whoCancelled
        }
    }
}

extension Adyen.Raise.Disputes.PatchableNotDeliveredInfo.WhatWasNotDelivered {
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

extension Adyen.Raise.Disputes.PatchableNotDeliveredInfo.WhoCancelled {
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

extension Adyen.Raise.Disputes.PatchableNotDeliveredInfo {
    public enum WhatWasNotDelivered: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goods
        case services
        case other(String)
    }
}

extension Adyen.Raise.Disputes.PatchableNotDeliveredInfo {
    public enum WhoCancelled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case cardholder
        case other(String)
    }
}

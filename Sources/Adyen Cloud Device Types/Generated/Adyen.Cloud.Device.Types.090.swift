import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardData: Hashable, Sendable, JSON.Coded {
        @Named("PaymentBrand")
        public var paymentBrand: String?
        @Named("MaskedPan")
        public var maskedPan: String?
        @Named("PaymentAccountRef")
        public var paymentAccountRef: String?
        @Named("EntryMode")
        public var entryMode: [Adyen.Cloud.Device.CardData.EntryMode]?
        @Named("CardCountryCode")
        public var cardCountryCode: String?
        @Named("ProtectedCardData")
        public var protectedCardData: IETF.RFC.`4648`.Base64.Bytes?
        @Named("SensitiveCardData")
        public var sensitiveCardData: Adyen.Cloud.Device.SensitiveCardData?
        @Named("PaymentToken")
        public var paymentToken: Adyen.Cloud.Device.PaymentToken?

        public init(
            paymentBrand: String? = nil,
            maskedPan: String? = nil,
            paymentAccountRef: String? = nil,
            entryMode: [Adyen.Cloud.Device.CardData.EntryMode]? = nil,
            cardCountryCode: String? = nil,
            protectedCardData: IETF.RFC.`4648`.Base64.Bytes? = nil,
            sensitiveCardData: Adyen.Cloud.Device.SensitiveCardData? = nil,
            paymentToken: Adyen.Cloud.Device.PaymentToken? = nil
        ) {
            self.paymentBrand = paymentBrand
            self.maskedPan = maskedPan
            self.paymentAccountRef = paymentAccountRef
            self.entryMode = entryMode
            self.cardCountryCode = cardCountryCode
            self.protectedCardData = protectedCardData
            self.sensitiveCardData = sensitiveCardData
            self.paymentToken = paymentToken
        }
    }
}

extension Adyen.Cloud.Device.CardData.EntryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RFID": .rfid
            case "Keyed": .keyed
            case "Manual": .manual
            case "File": .file
            case "Scanned": .scanned
            case "MagStripe": .magStripe
            case "ICC": .icc
            case "SynchronousICC": .synchronousIcc
            case "Tapped": .tapped
            case "Contactless": .contactless
            case "Mobile": .mobile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rfid: "RFID"
        case .keyed: "Keyed"
        case .manual: "Manual"
        case .file: "File"
        case .scanned: "Scanned"
        case .magStripe: "MagStripe"
        case .icc: "ICC"
        case .synchronousIcc: "SynchronousICC"
        case .tapped: "Tapped"
        case .contactless: "Contactless"
        case .mobile: "Mobile"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.CardData {
    public enum EntryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rfid
        case keyed
        case manual
        case file
        case scanned
        case magStripe
        case icc
        case synchronousIcc
        case tapped
        case contactless
        case mobile
        case other(String)
    }
}

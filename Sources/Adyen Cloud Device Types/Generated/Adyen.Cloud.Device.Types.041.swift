public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentData: Hashable, Sendable, JSON.Coded {
        @Named("PaymentType")
        public var paymentType: Adyen.Cloud.Device.PaymentData.PaymentType?
        @Named("SplitPaymentFlag")
        public var splitPaymentFlag: Bool?
        @Named("RequestedValidityDate")
        public var requestedValidityDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("CardAcquisitionReference")
        public var cardAcquisitionReference: Adyen.Cloud.Device.TransactionIDType?
        @Named("Instalment")
        public var instalment: Adyen.Cloud.Device.Instalment?
        @Named("PaymentInstrumentData")
        public var paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData?

        @inline(never)
        public init(
            paymentType: Adyen.Cloud.Device.PaymentData.PaymentType? = nil,
            splitPaymentFlag: Bool? = nil,
            requestedValidityDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            cardAcquisitionReference: Adyen.Cloud.Device.TransactionIDType? = nil,
            instalment: Adyen.Cloud.Device.Instalment? = nil,
            paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData? = nil
        ) {
            self.paymentType = paymentType
            self.splitPaymentFlag = splitPaymentFlag
            self.requestedValidityDate = requestedValidityDate
            self.cardAcquisitionReference = cardAcquisitionReference
            self.instalment = instalment
            self.paymentInstrumentData = paymentInstrumentData
        }
    }
}

extension Adyen.Cloud.Device.PaymentData.PaymentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Normal": .normal
            case "Refund": .refund
            case "OneTimeReservation": .oneTimeReservation
            case "FirstReservation": .firstReservation
            case "UpdateReservation": .updateReservation
            case "Completion": .completion
            case "CashAdvance": .cashAdvance
            case "CashDeposit": .cashDeposit
            case "Recurring": .recurring
            case "Instalment": .instalment
            case "IssuerInstalment": .issuerInstalment
            case "PaidOut": .paidOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "Normal"
        case .refund: "Refund"
        case .oneTimeReservation: "OneTimeReservation"
        case .firstReservation: "FirstReservation"
        case .updateReservation: "UpdateReservation"
        case .completion: "Completion"
        case .cashAdvance: "CashAdvance"
        case .cashDeposit: "CashDeposit"
        case .recurring: "Recurring"
        case .instalment: "Instalment"
        case .issuerInstalment: "IssuerInstalment"
        case .paidOut: "PaidOut"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.PaymentData {
    public enum PaymentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case refund
        case oneTimeReservation
        case firstReservation
        case updateReservation
        case completion
        case cashAdvance
        case cashDeposit
        case recurring
        case instalment
        case issuerInstalment
        case paidOut
        case other(String)
    }
}

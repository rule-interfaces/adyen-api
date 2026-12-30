public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentResult: Hashable, Sendable, JSON.Coded {
        @Named("PaymentType")
        public var paymentType: Adyen.Cloud.Device.PaymentResult.PaymentType?
        @Named("PaymentInstrumentData")
        public var paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData?
        @Named("AmountsResp")
        public var amountsResp: Adyen.Cloud.Device.AmountsResp?
        @Named("Instalment")
        public var instalment: Adyen.Cloud.Device.Instalment?
        @Named("CurrencyConversion")
        public var currencyConversion: [Adyen.Cloud.Device.CurrencyConversion]?
        @Named("MerchantOverrideFlag")
        public var merchantOverrideFlag: Bool?
        @Named("CapturedSignature")
        public var capturedSignature: Adyen.Cloud.Device.CapturedSignature?
        @Named("ProtectedSignature")
        public var protectedSignature: IETF.RFC.`4648`.Base64.Bytes?
        @Named("CustomerLanguage")
        public var customerLanguage: String?
        @Named("OnlineFlag")
        public var onlineFlag: Bool?
        @Named("AuthenticationMethod")
        public var authenticationMethod: [Adyen.Cloud.Device.PaymentResult.AuthenticationMethod]?
        @Named("ValidityDate")
        public var validityDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("PaymentAcquirerData")
        public var paymentAcquirerData: Adyen.Cloud.Device.PaymentAcquirerData?

        @inline(never)
        public init(
            paymentType: Adyen.Cloud.Device.PaymentResult.PaymentType? = nil,
            paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData? = nil,
            amountsResp: Adyen.Cloud.Device.AmountsResp? = nil,
            instalment: Adyen.Cloud.Device.Instalment? = nil,
            currencyConversion: [Adyen.Cloud.Device.CurrencyConversion]? = nil,
            merchantOverrideFlag: Bool? = nil,
            capturedSignature: Adyen.Cloud.Device.CapturedSignature? = nil,
            protectedSignature: IETF.RFC.`4648`.Base64.Bytes? = nil,
            customerLanguage: String? = nil,
            onlineFlag: Bool? = nil,
            authenticationMethod: [Adyen.Cloud.Device.PaymentResult.AuthenticationMethod]? = nil,
            validityDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            paymentAcquirerData: Adyen.Cloud.Device.PaymentAcquirerData? = nil
        ) {
            self.paymentType = paymentType
            self.paymentInstrumentData = paymentInstrumentData
            self.amountsResp = amountsResp
            self.instalment = instalment
            self.currencyConversion = currencyConversion
            self.merchantOverrideFlag = merchantOverrideFlag
            self.capturedSignature = capturedSignature
            self.protectedSignature = protectedSignature
            self.customerLanguage = customerLanguage
            self.onlineFlag = onlineFlag
            self.authenticationMethod = authenticationMethod
            self.validityDate = validityDate
            self.paymentAcquirerData = paymentAcquirerData
        }
    }
}

extension Adyen.Cloud.Device.PaymentResult.PaymentType {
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

extension Adyen.Cloud.Device.PaymentResult.AuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Bypass": .bypass
            case "ManualVerification": .manualVerification
            case "MerchantAuthentication": .merchantAuthentication
            case "OfflinePIN": .offlinePin
            case "OnlinePIN": .onlinePin
            case "PaperSignature": .paperSignature
            case "SecuredChannel": .securedChannel
            case "SecureCertificate": .secureCertificate
            case "SecureNoCertificate": .secureNoCertificate
            case "SignatureCapture": .signatureCapture
            case "UnknownMethod": .unknownMethod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bypass: "Bypass"
        case .manualVerification: "ManualVerification"
        case .merchantAuthentication: "MerchantAuthentication"
        case .offlinePin: "OfflinePIN"
        case .onlinePin: "OnlinePIN"
        case .paperSignature: "PaperSignature"
        case .securedChannel: "SecuredChannel"
        case .secureCertificate: "SecureCertificate"
        case .secureNoCertificate: "SecureNoCertificate"
        case .signatureCapture: "SignatureCapture"
        case .unknownMethod: "UnknownMethod"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.PaymentResult {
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

extension Adyen.Cloud.Device.PaymentResult {
    public enum AuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bypass
        case manualVerification
        case merchantAuthentication
        case offlinePin
        case onlinePin
        case paperSignature
        case securedChannel
        case secureCertificate
        case secureNoCertificate
        case signatureCapture
        case unknownMethod
        case other(String)
    }
}

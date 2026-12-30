import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDS2RequestData: Hashable, Sendable, JSON.Coded {
        @Named("deviceChannel")
        public var deviceChannel: String
        @Named("acctInfo")
        public var acctInfo: Adyen.Checkout.AcctInfo?
        @Named("acctType")
        public var acctType: Adyen.Checkout.ThreeDS2RequestData.AcctType?
        @Named("acquirerBIN")
        public var acquirerBin: String?
        @Named("acquirerMerchantID")
        public var acquirerMerchantId: String?
        @Named("addrMatch")
        public var addrMatch: Adyen.Checkout.ThreeDS2RequestData.AddrMatch?
        @Named("authenticationOnly")
        public var authenticationOnly: Bool?
        @Named("challengeIndicator")
        public var challengeIndicator: Adyen.Checkout.ThreeDS2RequestData.ChallengeIndicator?
        @Named("deviceRenderOptions")
        public var deviceRenderOptions: Adyen.Checkout.DeviceRenderOptions?
        @Named("homePhone")
        public var homePhone: Adyen.Checkout.Phone?
        public var mcc: String?
        @Named("merchantName")
        public var merchantName: String?
        @Named("messageVersion")
        public var messageVersion: String?
        @Named("mobilePhone")
        public var mobilePhone: Adyen.Checkout.Phone?
        @Named("notificationURL")
        public var notificationUrl: String?
        @Named("payTokenInd")
        public var payTokenInd: Bool?
        @Named("paymentAuthenticationUseCase")
        public var paymentAuthenticationUseCase: String?
        @Named("purchaseInstalData")
        public var purchaseInstalData: String?
        @Named("recurringExpiry")
        public var recurringExpiry: String?
        @Named("recurringFrequency")
        public var recurringFrequency: String?
        @Named("sdkAppID")
        public var sdkAppId: String?
        @Named("sdkEncData")
        public var sdkEncData: String?
        @Named("sdkEphemPubKey")
        public var sdkEphemPubKey: Adyen.Checkout.SDKEphemPubKey?
        @Named("sdkMaxTimeout")
        public var sdkMaxTimeout: Int32?
        @Named("sdkReferenceNumber")
        public var sdkReferenceNumber: String?
        @Named("sdkTransID")
        public var sdkTransId: String?
        @Named("sdkVersion")
        public var sdkVersion: String?
        @Named("threeDSCompInd")
        public var threeDsCompInd: String?
        @Named("threeDSRequestorAuthenticationInd")
        public var threeDsRequestorAuthenticationInd: String?
        @Named("threeDSRequestorAuthenticationInfo")
        public var threeDsRequestorAuthenticationInfo: Adyen.Checkout.ThreeDSRequestorAuthenticationInfo?
        @Named("threeDSRequestorChallengeInd")
        public var threeDsRequestorChallengeInd: Adyen.Checkout.ThreeDS2RequestData.ThreeDSRequestorChallengeInd?
        @Named("threeDSRequestorID")
        public var threeDsRequestorId: String?
        @Named("threeDSRequestorName")
        public var threeDsRequestorName: String?
        @Named("threeDSRequestorPriorAuthenticationInfo")
        public var threeDsRequestorPriorAuthenticationInfo: Adyen.Checkout.ThreeDSRequestorPriorAuthenticationInfo?
        @Named("threeDSRequestorURL")
        public var threeDsRequestorUrl: String?
        @Named("transType")
        public var transType: Adyen.Checkout.ThreeDS2RequestData.TransType?
        @Named("transactionType")
        public var transactionType: Adyen.Checkout.ThreeDS2RequestData.TransactionType?
        @Named("whiteListStatus")
        public var whiteListStatus: String?
        @Named("workPhone")
        public var workPhone: Adyen.Checkout.Phone?

        @inline(never)
        public init(
            deviceChannel: String,
            acctInfo: Adyen.Checkout.AcctInfo? = nil,
            acctType: Adyen.Checkout.ThreeDS2RequestData.AcctType? = nil,
            acquirerBin: String? = nil,
            acquirerMerchantId: String? = nil,
            addrMatch: Adyen.Checkout.ThreeDS2RequestData.AddrMatch? = nil,
            authenticationOnly: Bool? = nil,
            challengeIndicator: Adyen.Checkout.ThreeDS2RequestData.ChallengeIndicator? = nil,
            deviceRenderOptions: Adyen.Checkout.DeviceRenderOptions? = nil,
            homePhone: Adyen.Checkout.Phone? = nil,
            mcc: String? = nil,
            merchantName: String? = nil,
            messageVersion: String? = nil,
            mobilePhone: Adyen.Checkout.Phone? = nil,
            notificationUrl: String? = nil,
            payTokenInd: Bool? = nil,
            paymentAuthenticationUseCase: String? = nil,
            purchaseInstalData: String? = nil,
            recurringExpiry: String? = nil,
            recurringFrequency: String? = nil,
            sdkAppId: String? = nil,
            sdkEncData: String? = nil,
            sdkEphemPubKey: Adyen.Checkout.SDKEphemPubKey? = nil,
            sdkMaxTimeout: Int32? = nil,
            sdkReferenceNumber: String? = nil,
            sdkTransId: String? = nil,
            sdkVersion: String? = nil,
            threeDsCompInd: String? = nil,
            threeDsRequestorAuthenticationInd: String? = nil,
            threeDsRequestorAuthenticationInfo: Adyen.Checkout.ThreeDSRequestorAuthenticationInfo? = nil,
            threeDsRequestorChallengeInd: Adyen.Checkout.ThreeDS2RequestData.ThreeDSRequestorChallengeInd? = nil,
            threeDsRequestorId: String? = nil,
            threeDsRequestorName: String? = nil,
            threeDsRequestorPriorAuthenticationInfo: Adyen.Checkout.ThreeDSRequestorPriorAuthenticationInfo? = nil,
            threeDsRequestorUrl: String? = nil,
            transType: Adyen.Checkout.ThreeDS2RequestData.TransType? = nil,
            transactionType: Adyen.Checkout.ThreeDS2RequestData.TransactionType? = nil,
            whiteListStatus: String? = nil,
            workPhone: Adyen.Checkout.Phone? = nil
        ) {
            self.deviceChannel = deviceChannel
            self.acctInfo = acctInfo
            self.acctType = acctType
            self.acquirerBin = acquirerBin
            self.acquirerMerchantId = acquirerMerchantId
            self.addrMatch = addrMatch
            self.authenticationOnly = authenticationOnly
            self.challengeIndicator = challengeIndicator
            self.deviceRenderOptions = deviceRenderOptions
            self.homePhone = homePhone
            self.mcc = mcc
            self.merchantName = merchantName
            self.messageVersion = messageVersion
            self.mobilePhone = mobilePhone
            self.notificationUrl = notificationUrl
            self.payTokenInd = payTokenInd
            self.paymentAuthenticationUseCase = paymentAuthenticationUseCase
            self.purchaseInstalData = purchaseInstalData
            self.recurringExpiry = recurringExpiry
            self.recurringFrequency = recurringFrequency
            self.sdkAppId = sdkAppId
            self.sdkEncData = sdkEncData
            self.sdkEphemPubKey = sdkEphemPubKey
            self.sdkMaxTimeout = sdkMaxTimeout
            self.sdkReferenceNumber = sdkReferenceNumber
            self.sdkTransId = sdkTransId
            self.sdkVersion = sdkVersion
            self.threeDsCompInd = threeDsCompInd
            self.threeDsRequestorAuthenticationInd = threeDsRequestorAuthenticationInd
            self.threeDsRequestorAuthenticationInfo = threeDsRequestorAuthenticationInfo
            self.threeDsRequestorChallengeInd = threeDsRequestorChallengeInd
            self.threeDsRequestorId = threeDsRequestorId
            self.threeDsRequestorName = threeDsRequestorName
            self.threeDsRequestorPriorAuthenticationInfo = threeDsRequestorPriorAuthenticationInfo
            self.threeDsRequestorUrl = threeDsRequestorUrl
            self.transType = transType
            self.transactionType = transactionType
            self.whiteListStatus = whiteListStatus
            self.workPhone = workPhone
        }
    }
}

extension Adyen.Checkout.ThreeDS2RequestData.AcctType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDS2RequestData.AddrMatch {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Y": .y
            case "N": .n
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .y: "Y"
        case .n: "N"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDS2RequestData.ChallengeIndicator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "noPreference": .noPreference
            case "requestNoChallenge": .requestNoChallenge
            case "requestChallenge": .requestChallenge
            case "requestChallengeAsMandate": .requestChallengeAsMandate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noPreference: "noPreference"
        case .requestNoChallenge: "requestNoChallenge"
        case .requestChallenge: "requestChallenge"
        case .requestChallengeAsMandate: "requestChallengeAsMandate"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDS2RequestData.ThreeDSRequestorChallengeInd {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
            case "06": ._06
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._02: "02"
        case ._03: "03"
        case ._04: "04"
        case ._05: "05"
        case ._06: "06"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDS2RequestData.TransType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "03": ._03
            case "10": ._10
            case "11": ._11
            case "28": ._28
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._01: "01"
        case ._03: "03"
        case ._10: "10"
        case ._11: "11"
        case ._28: "28"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDS2RequestData.TransactionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "goodsOrServicePurchase": .goodsOrServicePurchase
            case "checkAcceptance": .checkAcceptance
            case "accountFunding": .accountFunding
            case "quasiCashTransaction": .quasiCashTransaction
            case "prepaidActivationAndLoad": .prepaidActivationAndLoad
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .goodsOrServicePurchase: "goodsOrServicePurchase"
        case .checkAcceptance: "checkAcceptance"
        case .accountFunding: "accountFunding"
        case .quasiCashTransaction: "quasiCashTransaction"
        case .prepaidActivationAndLoad: "prepaidActivationAndLoad"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDS2RequestData {
    public enum AcctType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDS2RequestData {
    public enum AddrMatch: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case y
        case n
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDS2RequestData {
    public enum ChallengeIndicator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPreference
        case requestNoChallenge
        case requestChallenge
        case requestChallengeAsMandate
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDS2RequestData {
    public enum ThreeDSRequestorChallengeInd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case _06
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDS2RequestData {
    public enum TransType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _03
        case _10
        case _11
        case _28
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDS2RequestData {
    public enum TransactionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case goodsOrServicePurchase
        case checkAcceptance
        case accountFunding
        case quasiCashTransaction
        case prepaidActivationAndLoad
        case other(String)
    }
}

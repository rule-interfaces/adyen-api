import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDSRequestData: Hashable, Sendable, JSON.Coded {
        @Named("challengeWindowSize")
        public var challengeWindowSize: Adyen.Checkout.ThreeDSRequestData.ChallengeWindowSize?
        @Named("dataOnly")
        public var dataOnly: Adyen.Checkout.ThreeDSRequestData.DataOnly?
        @Named("nativeThreeDS")
        public var nativeThreeDs: Adyen.Checkout.ThreeDSRequestData.NativeThreeDS?
        @Named("threeDSVersion")
        public var threeDsVersion: Adyen.Checkout.ThreeDSRequestData.ThreeDSVersion?

        public init(
            challengeWindowSize: Adyen.Checkout.ThreeDSRequestData.ChallengeWindowSize? = nil,
            dataOnly: Adyen.Checkout.ThreeDSRequestData.DataOnly? = nil,
            nativeThreeDs: Adyen.Checkout.ThreeDSRequestData.NativeThreeDS? = nil,
            threeDsVersion: Adyen.Checkout.ThreeDSRequestData.ThreeDSVersion? = nil
        ) {
            self.challengeWindowSize = challengeWindowSize
            self.dataOnly = dataOnly
            self.nativeThreeDs = nativeThreeDs
            self.threeDsVersion = threeDsVersion
        }
    }
}

extension Adyen.Checkout.ThreeDSRequestData.ChallengeWindowSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "01": ._01
            case "02": ._02
            case "03": ._03
            case "04": ._04
            case "05": ._05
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
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDSRequestData.DataOnly {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "false": .`false`
            case "true": .`true`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`false`: "false"
        case .`true`: "true"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDSRequestData.NativeThreeDS {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preferred": .preferred
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preferred: "preferred"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDSRequestData.ThreeDSVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2.1.0": ._210
            case "2.2.0": ._220
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._210: "2.1.0"
        case ._220: "2.2.0"
        case .other(let value): value
        }
    }
}

extension Adyen.Checkout.ThreeDSRequestData {
    public enum ChallengeWindowSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _01
        case _02
        case _03
        case _04
        case _05
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDSRequestData {
    public enum DataOnly: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `false`
        case `true`
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDSRequestData {
    public enum NativeThreeDS: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preferred
        case disabled
        case other(String)
    }
}

extension Adyen.Checkout.ThreeDSRequestData {
    public enum ThreeDSVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _210
        case _220
        case other(String)
    }
}

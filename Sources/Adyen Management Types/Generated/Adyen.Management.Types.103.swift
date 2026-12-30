import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KlarnaInfo: Hashable, Sendable, JSON.Coded {
        @Named("disputeEmail")
        public var disputeEmail: String
        public var region: Adyen.Management.KlarnaInfo.Region
        @Named("supportEmail")
        public var supportEmail: String
        @Named("autoCapture")
        public var autoCapture: Bool?

        public init(disputeEmail: String, region: Adyen.Management.KlarnaInfo.Region, supportEmail: String, autoCapture: Bool? = nil) {
            self.disputeEmail = disputeEmail
            self.region = region
            self.supportEmail = supportEmail
            self.autoCapture = autoCapture
        }
    }
}

extension Adyen.Management.KlarnaInfo.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NA": .na
            case "EU": .eu
            case "CH": .ch
            case "AU": .au
            case "US": .us
            case "CA": .ca
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .na: "NA"
        case .eu: "EU"
        case .ch: "CH"
        case .au: "AU"
        case .us: "US"
        case .ca: "CA"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.KlarnaInfo {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case na
        case eu
        case ch
        case au
        case us
        case ca
        case other(String)
    }
}

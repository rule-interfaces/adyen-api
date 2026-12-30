import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KlarnaResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("autoCapture")
        public var autoCapture: Bool?
        @Named("disputeEmail")
        public var disputeEmail: String?
        public var region: Adyen.Management.KlarnaResponseInfo.Region?
        @Named("supportEmail")
        public var supportEmail: String?

        public init(autoCapture: Bool? = nil, disputeEmail: String? = nil, region: Adyen.Management.KlarnaResponseInfo.Region? = nil, supportEmail: String? = nil) {
            self.autoCapture = autoCapture
            self.disputeEmail = disputeEmail
            self.region = region
            self.supportEmail = supportEmail
        }
    }
}

extension Adyen.Management.KlarnaResponseInfo.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AU": .au
            case "CA": .ca
            case "CH": .ch
            case "EU": .eu
            case "NA": .na
            case "US": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .au: "AU"
        case .ca: "CA"
        case .ch: "CH"
        case .eu: "EU"
        case .na: "NA"
        case .us: "US"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.KlarnaResponseInfo {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case au
        case ca
        case ch
        case eu
        case na
        case us
        case other(String)
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackData: Hashable, Sendable, JSON.Coded {
        @Named("TrackValue")
        public var trackValue: String
        @Named("TrackNumb")
        public var trackNumb: Int64?
        @Named("TrackFormat")
        public var trackFormat: Adyen.Cloud.Device.TrackData.TrackFormat?

        public init(trackValue: String, trackNumb: Int64? = nil, trackFormat: Adyen.Cloud.Device.TrackData.TrackFormat? = nil) {
            self.trackValue = trackValue
            self.trackNumb = trackNumb
            self.trackFormat = trackFormat
        }
    }
}

extension Adyen.Cloud.Device.TrackData.TrackFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISO": .iso
            case "JIS-I": .jisI
            case "JIS-II": .jisIi
            case "AAMVA": .aamva
            case "CMC-7": .cmc7
            case "E-13B": .e13B
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iso: "ISO"
        case .jisI: "JIS-I"
        case .jisIi: "JIS-II"
        case .aamva: "AAMVA"
        case .cmc7: "CMC-7"
        case .e13B: "E-13B"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.TrackData {
    public enum TrackFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iso
        case jisI
        case jisIi
        case aamva
        case cmc7
        case e13B
        case other(String)
    }
}

extension Adyen.Cloud.Device.TrackData: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "trackValue": "hidden",
                "trackNumb": trackNumb as Any,
                "trackFormat": trackFormat as Any,
            ],
            displayStyle: .struct
        )
    }
}

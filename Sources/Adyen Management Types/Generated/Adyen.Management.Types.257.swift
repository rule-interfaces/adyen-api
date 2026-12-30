public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JapaneseLocalizedAddress: Hashable, Sendable, JSON.Coded {
        public var fields: Adyen.Management.JapaneseLocalizedAddressFields
        public var script: Adyen.Management.JapaneseLocalizedAddress.Script

        public init(fields: Adyen.Management.JapaneseLocalizedAddressFields, script: Adyen.Management.JapaneseLocalizedAddress.Script) {
            self.fields = fields
            self.script = script
        }
    }
}

extension Adyen.Management.JapaneseLocalizedAddress.Script {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ja-Kana": .jaKana
            case "ja-Hani": .jaHani
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jaKana: "ja-Kana"
        case .jaHani: "ja-Hani"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.JapaneseLocalizedAddress {
    public enum Script: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jaKana
        case jaHani
        case other(String)
    }
}

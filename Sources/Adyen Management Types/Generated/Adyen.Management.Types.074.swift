public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThemeWithAssetDetails: Hashable, Sendable, JSON.Coded {
        public var assets: [Adyen.Management.ThemeAsset]
        public var id: String
        public var mode: Adyen.Management.ThemeWithAssetDetails.Mode
        public var name: String

        public init(assets: [Adyen.Management.ThemeAsset], id: String, mode: Adyen.Management.ThemeWithAssetDetails.Mode, name: String) {
            self.assets = assets
            self.id = id
            self.mode = mode
            self.name = name
        }
    }
}

extension Adyen.Management.ThemeWithAssetDetails.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dark": .dark
            case "light": .light
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dark: "dark"
        case .light: "light"
        case .other(let value): value
        }
    }
}

extension Adyen.Management.ThemeWithAssetDetails {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dark
        case light
        case other(String)
    }
}

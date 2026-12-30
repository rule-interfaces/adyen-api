public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateThemeResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var mode: Adyen.Management.UpdateThemeResponse.Mode
        public var name: String

        public init(id: String, mode: Adyen.Management.UpdateThemeResponse.Mode, name: String) {
            self.id = id
            self.mode = mode
            self.name = name
        }
    }
}

extension Adyen.Management.UpdateThemeResponse.Mode {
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

extension Adyen.Management.UpdateThemeResponse {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dark
        case light
        case other(String)
    }
}

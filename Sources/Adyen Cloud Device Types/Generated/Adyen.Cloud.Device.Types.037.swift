import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MenuEntry: Hashable, Sendable, JSON.Coded {
        @Named("OutputFormat")
        public var outputFormat: Adyen.Cloud.Device.MenuEntry.OutputFormat
        @Named("MenuEntryTag")
        public var menuEntryTag: Adyen.Cloud.Device.MenuEntry.MenuEntryTag?
        @Named("DefaultSelectedFlag")
        public var defaultSelectedFlag: Bool?
        @Named("PredefinedContent")
        public var predefinedContent: Adyen.Cloud.Device.PredefinedContent?
        @Named("OutputText")
        public var outputText: [Adyen.Cloud.Device.OutputText]?
        @Named("OutputXHTML")
        public var outputXhtml: IETF.RFC.`4648`.Base64.Bytes?

        public init(
            outputFormat: Adyen.Cloud.Device.MenuEntry.OutputFormat,
            menuEntryTag: Adyen.Cloud.Device.MenuEntry.MenuEntryTag? = nil,
            defaultSelectedFlag: Bool? = nil,
            predefinedContent: Adyen.Cloud.Device.PredefinedContent? = nil,
            outputText: [Adyen.Cloud.Device.OutputText]? = nil,
            outputXhtml: IETF.RFC.`4648`.Base64.Bytes? = nil
        ) {
            self.outputFormat = outputFormat
            self.menuEntryTag = menuEntryTag
            self.defaultSelectedFlag = defaultSelectedFlag
            self.predefinedContent = predefinedContent
            self.outputText = outputText
            self.outputXhtml = outputXhtml
        }
    }
}

extension Adyen.Cloud.Device.MenuEntry.MenuEntryTag {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Selectable": .selectable
            case "NonSelectable": .nonSelectable
            case "SubMenu": .subMenu
            case "NonSelectableSubMenu": .nonSelectableSubMenu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .selectable: "Selectable"
        case .nonSelectable: "NonSelectable"
        case .subMenu: "SubMenu"
        case .nonSelectableSubMenu: "NonSelectableSubMenu"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.MenuEntry.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MessageRef": .messageRef
            case "Text": .text
            case "XHTML": .xhtml
            case "BarCode": .barCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .messageRef: "MessageRef"
        case .text: "Text"
        case .xhtml: "XHTML"
        case .barCode: "BarCode"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.MenuEntry {
    public enum MenuEntryTag: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case selectable
        case nonSelectable
        case subMenu
        case nonSelectableSubMenu
        case other(String)
    }
}

extension Adyen.Cloud.Device.MenuEntry {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case messageRef
        case text
        case xhtml
        case barCode
        case other(String)
    }
}

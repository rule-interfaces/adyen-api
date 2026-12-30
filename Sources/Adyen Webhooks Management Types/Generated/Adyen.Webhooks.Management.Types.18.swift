import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalSettingsData: Hashable, Sendable, JSON.Coded {
        @Named("updateSource")
        public var updateSource: Adyen.Webhooks.Management.TerminalSettingsData.UpdateSource
        public var user: String
        @Named("companyId")
        public var companyId: String?
        @Named("merchantId")
        public var merchantId: String?
        @Named("storeId")
        public var storeId: String?
        @Named("terminalId")
        public var terminalId: String?

        public init(
            updateSource: Adyen.Webhooks.Management.TerminalSettingsData.UpdateSource,
            user: String,
            companyId: String? = nil,
            merchantId: String? = nil,
            storeId: String? = nil,
            terminalId: String? = nil
        ) {
            self.updateSource = updateSource
            self.user = user
            self.companyId = companyId
            self.merchantId = merchantId
            self.storeId = storeId
            self.terminalId = terminalId
        }
    }
}

extension Adyen.Webhooks.Management.TerminalSettingsData.UpdateSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Customer Area": .customerArea
            case "Management Api": .managementApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerArea: "Customer Area"
        case .managementApi: "Management Api"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Management.TerminalSettingsData {
    public enum UpdateSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerArea
        case managementApi
        case other(String)
    }
}

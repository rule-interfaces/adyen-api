import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalSettingsResponse: Hashable, Sendable, JSON.Coded {
        @Named("excludeEventCodes")
        public var excludeEventCodes: [String]?
        @Named("includeEventCodes")
        public var includeEventCodes: [String]?
        public var properties: [String: Bool]?

        public init(excludeEventCodes: [String]? = nil, includeEventCodes: [String]? = nil, properties: [String: Bool]? = nil) {
            self.excludeEventCodes = excludeEventCodes
            self.includeEventCodes = includeEventCodes
            self.properties = properties
        }
    }
}

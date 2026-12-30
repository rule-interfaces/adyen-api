import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalSettings: Hashable, Sendable, JSON.Coded {
        @Named("includeEventCodes")
        public var includeEventCodes: [String]?
        public var properties: [String: Bool]?

        public init(includeEventCodes: [String]? = nil, properties: [String: Bool]? = nil) {
            self.includeEventCodes = includeEventCodes
            self.properties = properties
        }
    }
}

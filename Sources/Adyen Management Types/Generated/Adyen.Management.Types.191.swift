public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var band: String?
        public var roaming: Bool?
        public var timeout: Int32?

        public init(band: String? = nil, roaming: Bool? = nil, timeout: Int32? = nil) {
            self.band = band
            self.roaming = roaming
            self.timeout = timeout
        }
    }
}

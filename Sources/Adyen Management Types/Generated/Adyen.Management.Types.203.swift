import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataCenter: Hashable, Sendable, JSON.Coded {
        @Named("livePrefix")
        public var livePrefix: String?
        public var name: String?

        public init(livePrefix: String? = nil, name: String? = nil) {
            self.livePrefix = livePrefix
            self.name = name
        }
    }
}

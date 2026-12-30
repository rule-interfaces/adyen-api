import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfflineProcessing: Hashable, Sendable, JSON.Coded {
        @Named("chipFloorLimit")
        public var chipFloorLimit: Int32?

        public init(chipFloorLimit: Int32? = nil) {
            self.chipFloorLimit = chipFloorLimit
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwishInfo: Hashable, Sendable, JSON.Coded {
        @Named("swishNumber")
        public var swishNumber: String

        public init(swishNumber: String) {
            self.swishNumber = swishNumber
        }
    }
}

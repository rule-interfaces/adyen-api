import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostStatus: Hashable, Sendable, JSON.Coded {
        @Named("AcquirerID")
        public var acquirerId: String
        @Named("IsReachableFlag")
        public var isReachableFlag: Bool?

        public init(acquirerId: String, isReachableFlag: Bool? = nil) {
            self.acquirerId = acquirerId
            self.isReachableFlag = isReachableFlag
        }
    }
}

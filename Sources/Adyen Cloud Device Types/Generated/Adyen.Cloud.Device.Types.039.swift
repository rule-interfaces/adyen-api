import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaleTerminalData: Hashable, Sendable, JSON.Coded {
        @Named("TotalsGroupID")
        public var totalsGroupId: String?

        public init(totalsGroupId: String? = nil) {
            self.totalsGroupId = totalsGroupId
        }
    }
}

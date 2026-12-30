import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoredValueAccountStatus: Hashable, Sendable, JSON.Coded {
        @Named("StoredValueAccountID")
        public var storedValueAccountId: Adyen.Cloud.Device.StoredValueAccountID
        @Named("CurrentBalance")
        public var currentBalance: JSON.Decimal?

        public init(storedValueAccountId: Adyen.Cloud.Device.StoredValueAccountID, currentBalance: JSON.Decimal? = nil) {
            self.storedValueAccountId = storedValueAccountId
            self.currentBalance = currentBalance
        }
    }
}

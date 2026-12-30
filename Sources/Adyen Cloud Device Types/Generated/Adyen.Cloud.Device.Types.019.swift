import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogoutRequest: Hashable, Sendable, JSON.Coded {
        @Named("MaintenanceAllowed")
        public var maintenanceAllowed: Bool?

        public init(maintenanceAllowed: Bool? = nil) {
            self.maintenanceAllowed = maintenanceAllowed
        }
    }
}

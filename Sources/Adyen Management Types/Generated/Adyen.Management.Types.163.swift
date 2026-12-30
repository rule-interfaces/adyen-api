import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReleaseUpdateDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Management.ReleaseUpdateDetails.TypeValue.releaseUpdate)
        public let type: Adyen.Management.ReleaseUpdateDetails.TypeValue
        @Named("updateAtFirstMaintenanceCall")
        public var updateAtFirstMaintenanceCall: Bool?

        public init(updateAtFirstMaintenanceCall: Bool? = nil) {
            self.updateAtFirstMaintenanceCall = updateAtFirstMaintenanceCall
            self.type = .releaseUpdate
        }

        private init(type: Adyen.Management.ReleaseUpdateDetails.TypeValue, updateAtFirstMaintenanceCall: Bool?) {
            self.type = type
            self.updateAtFirstMaintenanceCall = updateAtFirstMaintenanceCall
        }
    }
}

extension Adyen.Management.ReleaseUpdateDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Management.ReleaseUpdateDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case releaseUpdate = "ReleaseUpdate"
    }
}

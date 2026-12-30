import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForceRebootDetails: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Management.ForceRebootDetails.TypeValue.forceReboot)
        public let type: Adyen.Management.ForceRebootDetails.TypeValue

        public init() {
            self.type = .forceReboot
        }

        private init(type: Adyen.Management.ForceRebootDetails.TypeValue) {
            self.type = type
        }
    }
}

extension Adyen.Management.ForceRebootDetails.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Management.ForceRebootDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forceReboot = "ForceReboot"
    }
}

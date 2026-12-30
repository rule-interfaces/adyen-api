import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminRequest: Hashable, Sendable, JSON.Coded {
        @Named("ServiceIdentification")
        public var serviceIdentification: String?

        public init(serviceIdentification: String? = nil) {
            self.serviceIdentification = serviceIdentification
        }
    }
}

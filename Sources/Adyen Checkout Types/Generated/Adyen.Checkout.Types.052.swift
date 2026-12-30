import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Company: Hashable, Sendable, JSON.Coded {
        public var homepage: String?
        public var name: String?
        @Named("registrationNumber")
        public var registrationNumber: String?
        @Named("registryLocation")
        public var registryLocation: String?
        @Named("taxId")
        public var taxId: String?
        public var type: String?

        public init(homepage: String? = nil, name: String? = nil, registrationNumber: String? = nil, registryLocation: String? = nil, taxId: String? = nil, type: String? = nil) {
            self.homepage = homepage
            self.name = name
            self.registrationNumber = registrationNumber
            self.registryLocation = registryLocation
            self.taxId = taxId
            self.type = type
        }
    }
}

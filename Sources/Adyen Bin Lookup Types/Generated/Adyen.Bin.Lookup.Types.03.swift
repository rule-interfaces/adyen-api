import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Bin.Lookup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostEstimateAssumptions: Hashable, Sendable, JSON.Coded {
        @Named("assume3DSecureAuthenticated")
        public var assume3DSecureAuthenticated: Bool?
        @Named("assumeLevel3Data")
        public var assumeLevel3Data: Bool?
        public var installments: Int32?

        public init(assume3DSecureAuthenticated: Bool? = nil, assumeLevel3Data: Bool? = nil, installments: Int32? = nil) {
            self.assume3DSecureAuthenticated = assume3DSecureAuthenticated
            self.assumeLevel3Data = assumeLevel3Data
            self.installments = installments
        }
    }
}

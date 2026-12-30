import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MealVoucherFRInfo: Hashable, Sendable, JSON.Coded {
        @Named("conecsId")
        public var conecsId: String
        public var siret: String
        @Named("subTypes")
        public var subTypes: [String]

        public init(conecsId: String, siret: String, subTypes: [String]) {
            self.conecsId = conecsId
            self.siret = siret
            self.subTypes = subTypes
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListThemesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.ThemeSummary]
        @Named("hasNextPage")
        public var hasNextPage: Bool

        public init(data: [Adyen.Management.ThemeSummary], hasNextPage: Bool) {
            self.data = data
            self.hasNextPage = hasNextPage
        }
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnboardingThemes: Hashable, Sendable, JSON.Coded {
        public var themes: [Adyen.Legal.Entity.OnboardingTheme]
        public var next: String?
        public var previous: String?

        public init(themes: [Adyen.Legal.Entity.OnboardingTheme], next: String? = nil, previous: String? = nil) {
            self.themes = themes
            self.next = next
            self.previous = previous
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accessibility: Hashable, Sendable, JSON.Coded {
        @Named("showAccessibilityButton")
        public var showAccessibilityButton: Bool?
        @Named("supportAccessibility")
        public var supportAccessibility: Bool?

        public init(showAccessibilityButton: Bool? = nil, supportAccessibility: Bool? = nil) {
            self.showAccessibilityButton = showAccessibilityButton
            self.supportAccessibility = supportAccessibility
        }
    }
}

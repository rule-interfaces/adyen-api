import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HomeScreenSettings: Hashable, Sendable, JSON.Coded {
        @Named("hideNavigationBar")
        public var hideNavigationBar: Bool?
        @Named("showPaymentsMenu")
        public var showPaymentsMenu: Bool?
        @Named("showSettingsMenu")
        public var showSettingsMenu: Bool?

        public init(hideNavigationBar: Bool? = nil, showPaymentsMenu: Bool? = nil, showSettingsMenu: Bool? = nil) {
            self.hideNavigationBar = hideNavigationBar
            self.showPaymentsMenu = showPaymentsMenu
            self.showSettingsMenu = showSettingsMenu
        }
    }
}

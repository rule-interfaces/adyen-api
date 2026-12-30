import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hardware: Hashable, Sendable, JSON.Coded {
        public var accessibility: Adyen.Management.Accessibility?
        @Named("displayMaximumBackLight")
        public var displayMaximumBackLight: Int32?
        @Named("maintenanceInterval")
        public var maintenanceInterval: Int32?
        @Named("resetTotalsHour")
        public var resetTotalsHour: Int32?
        @Named("restartHour")
        public var restartHour: Int32?
        public var volume: Adyen.Management.Volume?

        public init(
            accessibility: Adyen.Management.Accessibility? = nil,
            displayMaximumBackLight: Int32? = nil,
            maintenanceInterval: Int32? = nil,
            resetTotalsHour: Int32? = nil,
            restartHour: Int32? = nil,
            volume: Adyen.Management.Volume? = nil
        ) {
            self.accessibility = accessibility
            self.displayMaximumBackLight = displayMaximumBackLight
            self.maintenanceInterval = maintenanceInterval
            self.resetTotalsHour = resetTotalsHour
            self.restartHour = restartHour
            self.volume = volume
        }
    }
}

public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AdyenRecurringContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var createPermit: AdyenRecurringContracts.API.CreatePermit { get }
            var disable: AdyenRecurringContracts.API.Disable { get }
            var disablePermit: AdyenRecurringContracts.API.DisablePermit { get }
            var listRecurringDetails: AdyenRecurringContracts.API.ListRecurringDetails { get }
            var notifyShopper: AdyenRecurringContracts.API.NotifyShopper { get }
            var scheduleAccountUpdater: AdyenRecurringContracts.API.ScheduleAccountUpdater { get }
        }
    }
}

extension AdyenRecurringContracts.API: HTTP.Interface {}

public import Adyen_Management_Contracts_3

extension Adyen.Management.Path.Terminals {
    public struct ScheduleActions: Sendable {
        package let contract: AdyenManagementContracts.API
    }
}

extension Adyen.Management.Path.Terminals {
    public var scheduleActions: Adyen.Management.Path.Terminals.ScheduleActions { .init(contract: contract) }
}

extension Adyen.Management.Path.Terminals.ScheduleActions {
    public func callAsFunction(
        actionDetails: AdyenManagementContracts3.Terminals.ScheduleActions.RequestValues.CallAsFunction.ActionDetails? = nil,
        scheduledAt: String? = nil,
        storeId: String? = nil,
        terminalIds: [String]? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ScheduleTerminalActionsResponse {
        try await self.contract.terminals.scheduleActions(
            AdyenManagementContracts3.Terminals.ScheduleActions.RequestValues.CallAsFunction(actionDetails: actionDetails, scheduledAt: scheduledAt, storeId: storeId, terminalIds: terminalIds)
        )
    }
}

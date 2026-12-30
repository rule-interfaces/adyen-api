import Adyen_Webhooks_Managed_Risk
import Testing

@Suite struct `Adyen.Webhooks.Managed.Risk.Example Tests` {}

extension `Adyen.Webhooks.Managed.Risk.Example Tests` {
    @Test
    func `the examples of Webhooks.Managed.Risk are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Managed.Risk.ManagedRiskBalanceBlockReleasedNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"Account holder for retail operations","id":"AH00000000000000000001","reference":"Store_001"},"amount":{"currency":"EUR","value":25000},"balanceAccount":{"description":"Main operating account","id":"BA00000000000000000001","reference":"OP_ACCT_MAIN"},"balancePlatform":"YOUR_BALANCE_PLATFORM","batchReference":"BATCH_REF_20250925","blockedBalanceAfter":{"currency":"EUR","value":-75000},"blockedBalanceBefore":{"currency":"EUR","value":-100000},"creationDate":"2025-09-25T14:30:00Z","valueDate":"2025-09-25T14:35:00Z"},"environment":"test","timestamp":"2025-09-25T14:35:00Z","type":"balancePlatform.managedRisk.balance.block.released"}"##
            ),
            "Webhooks.Managed.Risk|balance-block-released"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverAppliedNotificationRequest.self,
                ##"{"data":{"accountHolderId":"AH00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","eventDate":"2025-01-19","id":"9313547924908349"},"environment":"test","type":"balancePlatform.managedRisk.reserveWaiver.applied"}"##
            ),
            "Webhooks.Managed.Risk|reserve-waiver-applied"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Managed.Risk.ManagedRiskReserveWaiverRemovedNotificationRequest.self,
                ##"{"data":{"accountHolderId":"AH00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","eventDate":"2025-01-19","id":"9313547924908349"},"environment":"test","type":"balancePlatform.managedRisk.reserveWaiver.removed"}"##
            ),
            "Webhooks.Managed.Risk|reserve-waiver-removed"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Managed.Risk.ManagedRiskRollingReserveAppliedNotificationRequest.self,
                ##"{"data":{"accountHolderId":"AH00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2025-01-19T13:37:38+02:00","id":"9313547924908349","rollingReservePercentage":10,"withHoldingPeriodInDays":30},"environment":"test","type":"balancePlatform.managedRisk.rollingReserve.applied"}"##
            ),
            "Webhooks.Managed.Risk|rolling-reserve-applied"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Managed.Risk.ManagedRiskRollingReserveLiftedNotificationRequest.self,
                ##"{"data":{"accountHolderId":"AH00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2025-01-19T13:37:38+02:00","id":"9313547924908349"},"environment":"test","type":"balancePlatform.managedRisk.rollingReserve.lifted"}"##
            ),
            "Webhooks.Managed.Risk|rolling-reserve-lifted"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Managed.Risk.ManagedRiskRollingReserveUpdatedNotificationRequest.self,
                ##"{"data":{"accountHolderId":"AH00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2025-01-19T13:37:38+02:00","id":"9313547924908349","rollingReservePercentage":15,"withHoldingPeriodInDays":45},"environment":"test","type":"balancePlatform.managedRisk.rollingReserve.updated"}"##
            ),
            "Webhooks.Managed.Risk|rolling-reserve-updated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Managed.Risk.ManagedRiskSettlementDelayLiftedNotificationRequest.self,
                ##"{"data":{"accountHolderId":"AH00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2025-01-19T13:37:38+02:00","id":"9313547924908349","reason":"riskReviewPeriodPassed"},"environment":"test","type":"balancePlatform.managedRisk.settlementDelay.lifted"}"##
            ),
            "Webhooks.Managed.Risk|settlement-delay-lifted"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Managed.Risk.ManagedRiskSettlementDelayNotificationRequest.self,
                ##"{"data":{"accountHolderId":"AH00000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","configurations":[{"paymentMethod":"standard","settlementDelay":5}],"creationDate":"2025-01-19T13:37:38+02:00","id":"9313547924908349","reason":"settlementDelayChanged"},"environment":"test","type":"balancePlatform.managedRisk.settlementDelay.updated"}"##
            ),
            "Webhooks.Managed.Risk|settlement-delay-updated"
        )
    }
}

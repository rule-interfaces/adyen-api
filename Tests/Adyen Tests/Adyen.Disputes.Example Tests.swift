import Adyen_Disputes
import Testing

@Suite struct `Adyen.Disputes.Example Tests` {}

extension `Adyen.Disputes.Example Tests` {
    @Test
    func `the examples of Disputes are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Disputes.API.AcceptDispute.RequestValues.CallAsFunction.self,
                ##"{"disputePspReference":"DZ4DPSHB4WD2WN82","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Disputes|post-acceptDispute-accept-dispute"
        )
        #expect(
            try Example.keeps(
                Adyen.Disputes.AcceptDisputeResponse.self,
                ##"{"disputeServiceResult":{"success":true}}"##
            ),
            "Disputes|post-acceptDispute-accept-dispute-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Disputes.API.DefendDispute.RequestValues.CallAsFunction.self,
                ##"{"defenseReasonCode":"SupplyDefenseMaterial","disputePspReference":"DZ4DPSHB4WD2WN82","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Disputes|post-defendDispute-defend-dispute"
        )
        #expect(
            try Example.keeps(
                Adyen.Disputes.DefendDisputeResponse.self,
                ##"{"disputeServiceResult":{"success":true}}"##
            ),
            "Disputes|post-defendDispute-defend-dispute-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Disputes.API.DeleteDisputeDefenseDocument.RequestValues.CallAsFunction.self,
                ##"{"defenseDocumentType":"DefenseMaterial","disputePspReference":"DZ4DPSHB4WD2WN82","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Disputes|post-deleteDisputeDefenseDocument-delete-dispute-defense-document"
        )
        #expect(
            try Example.keeps(
                Adyen.Disputes.DeleteDefenseDocumentResponse.self,
                ##"{"disputeServiceResult":{"success":true}}"##
            ),
            "Disputes|post-deleteDisputeDefenseDocument-delete-dispute-defense-document-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Disputes.API.RetrieveApplicableDefenseReasons.RequestValues.CallAsFunction.self,
                ##"{"disputePspReference":"DZ4DPSHB4WD2WN82","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT"}"##
            ),
            "Disputes|post-retrieveApplicableDefenseReasons-retrieve-defense-reasons"
        )
        #expect(
            try Example.keeps(
                Adyen.Disputes.DefenseReasonsResponse.self,
                ##"{"defenseReasons":[{"defenseDocumentTypes":[{"available":false,"defenseDocumentTypeCode":"TIDorInvoice","requirementLevel":"Optional"},{"available":false,"defenseDocumentTypeCode":"GoodsNotReturned","requirementLevel":"Required"}],"defenseReasonCode":"GoodsNotReturned","satisfied":false},{"defenseDocumentTypes":[{"available":false,"defenseDocumentTypeCode":"TIDorInvoice","requirementLevel":"Optional"},{"available":false,"defenseDocumentTypeCode":"GoodsRepairedOrReplaced","requirementLevel":"Required"}],"defenseReasonCode":"GoodsRepairedOrReplaced","satisfied":false},{"defenseDocumentTypes":[{"available":false,"defenseDocumentTypeCode":"GoodsWereAsDescribed","requirementLevel":"Required"},{"available":false,"defenseDocumentTypeCode":"TIDorInvoice","requirementLevel":"Required"}],"defenseReasonCode":"GoodsWereAsDescribed","satisfied":false},{"defenseDocumentTypes":[{"available":false,"defenseDocumentTypeCode":"TIDorInvoice","requirementLevel":"Optional"},{"available":false,"defenseDocumentTypeCode":"DefenseMaterial","requirementLevel":"Required"}],"defenseReasonCode":"SupplyDefenseMaterial","satisfied":false}],"disputeServiceResult":{"success":true}}"##
            ),
            "Disputes|post-retrieveApplicableDefenseReasons-retrieve-defense-reasons-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Disputes.SupplyDefenseDocumentResponse.self,
                ##"{"disputeServiceResult":{"success":true}}"##
            ),
            "Disputes|post-supplyDefenseDocument-supply-defense-document-200"
        )
    }
}

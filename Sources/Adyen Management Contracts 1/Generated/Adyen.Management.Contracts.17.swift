public import Adyen_Management_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AdyenManagementContracts1.Companies.CampaignManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(companyId: String, donationCampaignId: String, status: String) async throws(Adyen.Management.Failure) -> Adyen.Management.DonationCampaign
        }
    }
}

extension AdyenManagementContracts1.Companies.CampaignManagement.Status: HTTP.Interface {}

extension AdyenManagementContracts1.Companies.CampaignManagement.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/companies"
        \.companyId
        "campaignManagement"
        \.donationCampaignId
        "status"
        \.status
    }
}

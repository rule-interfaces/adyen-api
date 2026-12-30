import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct TerminalLogos: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var terminalLogos: Adyen.Management.Path.Company.TerminalLogos { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.TerminalLogos {
    public func get(model: String) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo {
        try await self.contract.companies.terminalLogos.get(companyId: self.companyId, AdyenManagementContracts1.Companies.TerminalLogos.Request.GetQuery(model: model))
    }

    public func update(model: String, data: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.Logo {
        try await self.contract.companies.terminalLogos.update(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.TerminalLogos.Request.UpdateQuery(model: model),
            AdyenManagementContracts1.Companies.TerminalLogos.Request.Update(data: data)
        )
    }
}

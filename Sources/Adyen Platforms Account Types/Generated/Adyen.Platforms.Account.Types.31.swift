public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MigrationData: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String?
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var migrated: Bool?
        @Named("migratedAccounts")
        public var migratedAccounts: [Adyen.Platforms.Account.MigratedAccounts]?
        @Named("migratedShareholders")
        public var migratedShareholders: [Adyen.Platforms.Account.MigratedShareholders]?
        @Named("migratedStores")
        public var migratedStores: [Adyen.Platforms.Account.MigratedStores]?
        @Named("migrationDate")
        public var migrationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountHolderId: String? = nil,
            balancePlatform: String? = nil,
            migrated: Bool? = nil,
            migratedAccounts: [Adyen.Platforms.Account.MigratedAccounts]? = nil,
            migratedShareholders: [Adyen.Platforms.Account.MigratedShareholders]? = nil,
            migratedStores: [Adyen.Platforms.Account.MigratedStores]? = nil,
            migrationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountHolderId = accountHolderId
            self.balancePlatform = balancePlatform
            self.migrated = migrated
            self.migratedAccounts = migratedAccounts
            self.migratedShareholders = migratedShareholders
            self.migratedStores = migratedStores
            self.migrationDate = migrationDate
        }
    }
}

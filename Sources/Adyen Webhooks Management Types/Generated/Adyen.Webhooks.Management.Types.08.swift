import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerminalAssignmentNotificationRequest: Hashable, Sendable, JSON.Coded {
        @Named("assignedToAccount")
        public var assignedToAccount: String
        @Named("eventDate")
        public var eventDate: String
        @Named("pspReference")
        public var pspReference: String
        @Named("uniqueTerminalId")
        public var uniqueTerminalId: String
        @Named("assignedToStore")
        public var assignedToStore: String?
        @Named("assignedToStoreId")
        public var assignedToStoreId: String?

        public init(assignedToAccount: String, eventDate: String, pspReference: String, uniqueTerminalId: String, assignedToStore: String? = nil, assignedToStoreId: String? = nil) {
            self.assignedToAccount = assignedToAccount
            self.eventDate = eventDate
            self.pspReference = pspReference
            self.uniqueTerminalId = uniqueTerminalId
            self.assignedToStore = assignedToStore
            self.assignedToStoreId = assignedToStoreId
        }
    }
}

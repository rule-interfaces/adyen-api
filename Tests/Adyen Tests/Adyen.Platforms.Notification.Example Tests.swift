import Adyen_Platforms_Notification
import Testing

@Suite struct `Adyen.Platforms.Notification.Example Tests` {}

extension `Adyen.Platforms.Notification.Example Tests` {
    @Test
    func `the examples of Platforms.Notification are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.API.CreateNotificationConfiguration.RequestValues.CallAsFunction.self,
                ##"{"configurationDetails":{"active":true,"description":"Unique description 123","eventConfigs":[{"eventType":"ACCOUNT_HOLDER_VERIFICATION","includeMode":"INCLUDE"}],"notifyPassword":"testPassword","notifyURL":"https://www.adyen.com/notification-handler","notifyUsername":"testUserName","sslProtocol":"TLSv13"}}"##
            ),
            "Platforms.Notification|post-createNotificationConfiguration-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.GetNotificationConfigurationResponse.self,
                ##"{"configurationDetails":{"active":true,"description":"Unique description 123","eventConfigs":[{"eventType":"ACCOUNT_HOLDER_VERIFICATION","includeMode":"INCLUDE"}],"notificationId":28468,"notifyURL":"https://www.adyen.com/notification-handler","sslProtocol":"TLSv13"},"pspReference":"8516178952380553"}"##
            ),
            "Platforms.Notification|post-createNotificationConfiguration-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.API.DeleteNotificationConfigurations.RequestValues.CallAsFunction.self,
                ##"{"notificationIds":[27891]}"##
            ),
            "Platforms.Notification|post-deleteNotificationConfigurations-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.GenericResponse.self,
                ##"{"pspReference":"8516480472498802"}"##
            ),
            "Platforms.Notification|post-deleteNotificationConfigurations-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.API.GetNotificationConfiguration.RequestValues.CallAsFunction.self,
                ##"{"notificationId":21259}"##
            ),
            "Platforms.Notification|post-getNotificationConfiguration-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.GetNotificationConfigurationResponse.self,
                ##"{"configurationDetails":{"active":true,"apiVersion":5,"description":"test","eventConfigs":[{"eventType":"ACCOUNT_HOLDER_VERIFICATION","includeMode":"INCLUDE"}],"notificationId":50054,"notifyURL":"https://www.adyen.com/notification-handler","sslProtocol":"TLSv13"},"pspReference":"8616480378704419"}"##
            ),
            "Platforms.Notification|post-getNotificationConfiguration-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.API.GetNotificationConfigurationList.RequestValues.CallAsFunction.self,
                ##"{}"##
            ),
            "Platforms.Notification|post-getNotificationConfigurationList-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.GetNotificationConfigurationListResponse.self,
                ##"{"configurations":[{"active":true,"description":"Unique description 12223","eventConfigs":[{"eventType":"ACCOUNT_HOLDER_VERIFICATION","includeMode":"INCLUDE"}],"notificationId":27893,"notifyURL":"https://www.adyen.com/notification-handler","sslProtocol":"TLSv13"},{"active":true,"description":"just testing things","eventConfigs":[{"eventType":"ACCOUNT_HOLDER_VERIFICATION","includeMode":"INCLUDE"}],"notificationId":25032,"notifyURL":"https://www.adyen.com/notification-handler","sslProtocol":"TLSv13"}],"pspReference":"8516480437185726"}"##
            ),
            "Platforms.Notification|post-getNotificationConfigurationList-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.API.TestNotificationConfiguration.RequestValues.CallAsFunction.self,
                ##"{"eventTypes":["ACCOUNT_HOLDER_VERIFICATION"],"notificationId":25032}"##
            ),
            "Platforms.Notification|post-testNotificationConfiguration-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.TestNotificationConfigurationResponse.self,
                ##"{"errorMessages":["The server did not respond with HTTP 2XX"],"eventTypes":["ACCOUNT_HOLDER_VERIFICATION"],"exchangeMessages":[{"messageCode":"Number","messageDescription":"1"},{"messageCode":"Title","messageDescription":"Test 1: 8616480452462678"}],"notificationId":25032,"okMessages":["...","ResponseTime_ms: 262","ResponseCode: 404"],"pspReference":"8616480452462678"}"##
            ),
            "Platforms.Notification|post-testNotificationConfiguration-basic-200"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.API.UpdateNotificationConfiguration.RequestValues.CallAsFunction.self,
                ##"{"configurationDetails":{"active":false,"description":"Test notif config 756","eventConfigs":[{"eventType":"ACCOUNT_HOLDER_CREATED","includeMode":"EXCLUDE"},{"eventType":"ACCOUNT_CREATED","includeMode":"INCLUDE"}],"notificationId":21259,"notifyPassword":"testPassword2","notifyURL":"https://www.adyen.com/notification-handler","notifyUsername":"testUserName2","sslProtocol":"TLSv13"}}"##
            ),
            "Platforms.Notification|post-updateNotificationConfiguration-basic"
        )
        #expect(
            try Example.keeps(
                Adyen.Platforms.Notification.GetNotificationConfigurationResponse.self,
                ##"{"configurationDetails":{"active":false,"description":"Test notif config 756","eventConfigs":[{"eventType":"ACCOUNT_CREATED","includeMode":"INCLUDE"},{"eventType":"ACCOUNT_HOLDER_CREATED","includeMode":"EXCLUDE"}],"notificationId":21259,"notifyURL":"https://www.adyen.com/notification-handler","sslProtocol":"TLSv13"},"pspReference":"8516178952580574"}"##
            ),
            "Platforms.Notification|post-updateNotificationConfiguration-basic-200"
        )
    }
}

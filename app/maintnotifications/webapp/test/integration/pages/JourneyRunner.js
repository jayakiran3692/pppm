sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/ust/plantmaintenance/maintnotifications/test/integration/pages/MaintNotificationsList",
	"com/ust/plantmaintenance/maintnotifications/test/integration/pages/MaintNotificationsObjectPage",
	"com/ust/plantmaintenance/maintnotifications/test/integration/pages/NotificationItemsObjectPage"
], function (JourneyRunner, MaintNotificationsList, MaintNotificationsObjectPage, NotificationItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/ust/plantmaintenance/maintnotifications') + '/test/flp.html#app-preview',
        pages: {
			onTheMaintNotificationsList: MaintNotificationsList,
			onTheMaintNotificationsObjectPage: MaintNotificationsObjectPage,
			onTheNotificationItemsObjectPage: NotificationItemsObjectPage
        },
        async: true
    });

    return runner;
});


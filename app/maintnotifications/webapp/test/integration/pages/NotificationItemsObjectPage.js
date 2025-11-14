sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'com.ust.plantmaintenance.maintnotifications',
            componentId: 'NotificationItemsObjectPage',
            contextPath: '/MaintNotifications/to_notify'
        },
        CustomPageDefinitions
    );
});
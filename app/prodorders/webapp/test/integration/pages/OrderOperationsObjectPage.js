sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'com.ust.productorders.prodorders',
            componentId: 'OrderOperationsObjectPage',
            contextPath: '/ProdOrders/to_order'
        },
        CustomPageDefinitions
    );
});
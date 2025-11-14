sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'com.ust.productorders.prodorders',
            componentId: 'ProdOrdersList',
            contextPath: '/ProdOrders'
        },
        CustomPageDefinitions
    );
});
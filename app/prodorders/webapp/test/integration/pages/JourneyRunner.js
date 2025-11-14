sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/ust/productorders/prodorders/test/integration/pages/ProdOrdersList",
	"com/ust/productorders/prodorders/test/integration/pages/ProdOrdersObjectPage",
	"com/ust/productorders/prodorders/test/integration/pages/OrderOperationsObjectPage"
], function (JourneyRunner, ProdOrdersList, ProdOrdersObjectPage, OrderOperationsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/ust/productorders/prodorders') + '/test/flp.html#app-preview',
        pages: {
			onTheProdOrdersList: ProdOrdersList,
			onTheProdOrdersObjectPage: ProdOrdersObjectPage,
			onTheOrderOperationsObjectPage: OrderOperationsObjectPage
        },
        async: true
    });

    return runner;
});


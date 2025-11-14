using productionplanningservice as service from '../../srv/service';
annotate service.ProdOrders with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'OrderID',
                Value : OrderID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Material_MaterialID',
                Value : Material_MaterialID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Quantity',
                Value : Quantity,
            },
            {
                $Type : 'UI.DataField',
                Label : 'UoM',
                Value : UoM,
            },
            {
                $Type : 'UI.DataField',
                Label : 'WorkCenter_WorkCenterID',
                Value : WorkCenter_WorkCenterID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'StartDate',
                Value : StartDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'DueDate',
                Value : DueDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Status',
                Value : Status,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
         {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet2',
            Label : 'Order Operation Information',
            Target : 'to_order/@UI.LineItem',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'OrderID',
            Value : OrderID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Material_MaterialID',
            Value : Material_MaterialID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Quantity',
            Value : Quantity,
        },
        {
            $Type : 'UI.DataField',
            Label : 'UoM',
            Value : UoM,
        },
        {
            $Type : 'UI.DataField',
            Label : 'WorkCenter_WorkCenterID',
            Value : WorkCenter_WorkCenterID,
        },
    ],
);
 
// annotate service.ProdOrders with {
//     Material @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'Materials',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : Material_MaterialID,
//                 ValueListProperty : 'MaterialID',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'Description',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'UoM',
//             },
//         ],
//     }
// };
 
// annotate service.ProdOrders with {
//     WorkCenter @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'WorkCenters',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : WorkCenter_WorkCenterID,
//                 ValueListProperty : 'WorkCenterID',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'Plant',
//             },
//             {
//                 $Type : 'Common.ValueListParameterDisplayOnly',
//                 ValueListProperty : 'Description',
//             },
//         ],
//     }
// };
 
annotate service.OrderOperations with @(
    UI.Facets : [
         {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet3',
            Label : 'Operation Component Information',
            Target : 'to_operation/@UI.LineItem',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'OpID',
            Value : OpID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'to_Order_OrderID',
            Value : to_Order_OrderID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SeqNo',
            Value : SeqNo,
        },
        {
            $Type : 'UI.DataField',
            Label : 'WorkCenter_WorkCenterID',
            Value : WorkCenter_WorkCenterID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'StdTimeMin',
            Value : StdTimeMin,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Status',
            Value : Status,
        },
    ],
);
// annotate service.OrderOperations with {
//     WorkCenter @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'WorkCenters',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : WorkCenter_WorkCenterID,
//                 ValueListProperty : 'WorkCenterID',
//             },
//         ],}};
// annotate service.OrderOperations with {
//     to_Order @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'ProdOrders',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : to_Order_OrderID,
//                 ValueListProperty : 'OrderID',
//             },
//         ],}};
annotate service.OperationComponents with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'CompID',
            Value : CompID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'to_Operation_OpID',
            Value : to_Operation_OpID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Material_MaterialID',
            Value :Material_MaterialID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Qty',
            Value : Qty,
        },
        {
            $Type : 'UI.DataField',
            Label : 'UoM',
            Value : UoM,
        },
    ],
);
// annotate service.OperationComponents with {
//     to_Operation @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'OrderOperations',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : to_Operation_OpID,
//                 ValueListProperty : 'OpID',
//             },
//         ],}};
// annotate service.OperationComponents with {
//      Material @Common.ValueList : {
//         $Type : 'Common.ValueListType',
//         CollectionPath : 'Materials',
//         Parameters : [
//             {
//                 $Type : 'Common.ValueListParameterInOut',
//                 LocalDataProperty : Material_MaterialID,
//                 ValueListProperty : 'MaterialID',
//             },
//         ],}};
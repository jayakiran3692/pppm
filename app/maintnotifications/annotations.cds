using productionplanningservice as service from '../../srv/service';
annotate service.MaintNotifications with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'NotifID',
                Value : NotifID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'NotifDate',
                Value : NotifDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Priority',
                Value : Priority,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Equip_EquipID',
                Value : Equip_EquipID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'FuncLoc_FuncLocID',
                Value : FuncLoc_FuncLocID,
            },
            {
                $Type : 'UI.DataField',
                Label : 'ShortText',
                Value : ShortText,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Status',
                Value : Status,
            },
            {
                $Type : 'UI.DataField',
                Label : 'ReportedBy',
                Value : ReportedBy,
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
            Label : 'Notification Item Information',
            Target : 'to_notify/@UI.LineItem',
        },
    ],
    
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'NotifID',
            Value : NotifID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'NotifDate',
            Value : NotifDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Priority',
            Value : Priority,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Equip_EquipID',
            Value : Equip_EquipID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'FuncLoc_FuncLocID',
            Value : FuncLoc_FuncLocID,
        },
    ],
);
 
annotate service.MaintNotifications with {
    Equip @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'Equipments',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : Equip_EquipID,
                ValueListProperty : 'EquipID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'Description',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'Location',
            },
        ],
    }
};
 
annotate service.MaintNotifications with {
    FuncLoc @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'FuncLocations',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : FuncLoc_FuncLocID,
                ValueListProperty : 'FuncLocID',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'Description',
            },
            {
                $Type : 'Common.ValueListParameterDisplayOnly',
                ValueListProperty : 'Plant',
            },
        ],
    }
};
annotate service.NotificationItems with @(
     UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet3',
            Label : 'Maintenance Task Information',
            Target : 'to_maintain/@UI.LineItem',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'ItemID',
            Value : ItemID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'to_Notification_NotifID',
            Value : to_Notification_NotifID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'DamageCode',
            Value : DamageCode,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Cause',
            Value : Cause,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Description',
            Value : Description,
        },
    ],
 
);
annotate service.NotificationItems with {
    to_Notification @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'MaintNotifications ',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : to_Notification_NotifID,
                ValueListProperty : 'NotifID',
            },
            // {
            //     $Type : 'Common.ValueListParameterDisplayOnly',
            //     ValueListProperty : 'NotifDate',
            // },
            // {
            //     $Type : 'Common.ValueListParameterDisplayOnly',
            //     ValueListProperty : 'Priority',
            // },
            // {
            //     $Type : 'Common.ValueListParameterDisplayOnly',
            //     ValueListProperty : 'Equip_EquipID',
            // },
            // {
            //     $Type : 'Common.ValueListParameterDisplayOnly',
            //     ValueListProperty : ' FuncLoc_FuncLocID',
            // },
        ],
    }
};
 
annotate service.MaintenanceTasks with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'TaskID',
            Value : TaskID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'to_Item_ItemID',
            Value : to_Item_ItemID,
        },
        {
            $Type : 'UI.DataField',
            Label : 'TaskText',
            Value : TaskText,
        },
        {
            $Type : 'UI.DataField',
            Label : 'PlannedStart',
            Value : PlannedStart,
        },
        {
            $Type : 'UI.DataField',
            Label : 'PlannedEnd',
            Value : PlannedEnd,
        },
        {
            $Type : 'UI.DataField',
            Label : 'PlannedEnd',
            Value : PlannedEnd,
        },
       {
            $Type : 'UI.DataField',
            Label : 'Status',
            Value : Status,
        },
    ],
 
);
annotate service.MaintenanceTasks with {
    to_Item @Common.ValueList : {
        $Type : 'Common.ValueListType',
        CollectionPath : 'NotificationItems',
        Parameters : [
            {
                $Type : 'Common.ValueListParameterInOut',
                LocalDataProperty : to_Item_ItemID,
                ValueListProperty : 'ItemID',
            },
            // {
            //     $Type : 'Common.ValueListParameterDisplayOnly',
            //     ValueListProperty : 'DamageCode',
            // },
            // {
            //     $Type : 'Common.ValueListParameterDisplayOnly',
            //     ValueListProperty : 'Cause',
            // },
            // {
            //     $Type : 'Common.ValueListParameterDisplayOnly',
            //     ValueListProperty : 'Description',
            // },
            // {
            //     $Type : 'Common.ValueListParameterDisplayOnly',
            //     ValueListProperty : ' to_Notification_NotifID',
            // },
        ],
    }
};

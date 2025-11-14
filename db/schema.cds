namespace pppm ;
entity Materials{
    key MaterialID : String;
    Description : String;
    UoM:String;
}
entity WorkCenters{
    key WorkCenterID : String;
   Plant : Integer;
    Description : String;
}
entity Equipments{
    key EquipID: String;
   Description: String;
    Location: String;
}
entity FuncLocations{
    key FuncLocID:String;
    Description : String;
   Plant:Integer;
 
}
 
entity ProdOrders{
    key OrderID : String;
    Material : Association to Materials ;
    Quantity : Decimal(9, 3);
    UoM: String;
    WorkCenter: Association to WorkCenters;
    StartDate : Date;
    DueDate : Date;
    Status : String;
    to_order : Association to many OrderOperations on to_order.to_Order= $self;
}
entity OrderOperations{
    Key OpID : String;
    to_Order : Association to ProdOrders;
    SeqNo : Integer;
    WorkCenter: Association to WorkCenters;
    StdTimeMin : Decimal(6, 2);
    Status : String;
    to_operation : Association to many OperationComponents on to_operation.to_Operation = $self;
}
 
entity OperationComponents{
    key CompID : String;
    to_Operation :  Association to OrderOperations;
    Material:Association  to Materials;
    Qty:Decimal(7,3);
    UoM:String;
 
}
 
entity MaintNotifications{
key NotifID : String;
NotifDate : Date;
Priority : String;
Equip : Association to Equipments;
FuncLoc : Association to FuncLocations;
ShortText : String;
Status : String;
ReportedBy : String;
to_notify : Association to many NotificationItems on to_notify.to_Notification = $self;
}
 
entity NotificationItems{
key ItemID: String;
to_Notification: Association to MaintNotifications;
DamageCode : String;
Cause : String;
Description : String;
to_maintain : Association to many MaintenanceTasks on to_maintain.to_Item = $self;
}
 
entity MaintenanceTasks{
key TaskID : String;
to_Item: Association to NotificationItems;
TaskText: String;
PlannedStart : Date;
PlannedEnd : Date;
Status : String;
}
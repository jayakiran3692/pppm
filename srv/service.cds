using {pppm as db} from '../db/schema';
 
service productionplanningservice{
    entity ProdOrders as projection on db.ProdOrders;
    entity OrderOperations as projection on db.OrderOperations;
    entity OperationComponents as projection on db.OperationComponents;
    entity Materials as projection on db.Materials;
    entity WorkCenters as projection on db.WorkCenters;
    entity Equipments as projection on db.Equipments;
    entity FuncLocations as projection on db.FuncLocations;
    entity MaintNotifications as projection on db.MaintNotifications;
    entity NotificationItems as projection on db.NotificationItems;
    entity MaintenanceTasks as projection on db.MaintenanceTasks;
}
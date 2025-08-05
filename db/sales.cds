namespace db;

using { managed, cuid } from '@sap/cds/common';

entity salesOrder : managed {
   @title : 'SO Number'
   key  soNumber: String(20);
    @title : 'Delivery Date'
    soDate: Date;
    @title : 'Sales Organization'
    salesOrg: String(4);
    @title : 'Order Type'
    soType: String(4);
    @title : 'Customer'
    customer: String(20);
    navToSalesItem: Association to many salesItem on navToSalesItem.id = $self;
    
}

entity salesItem : managed, cuid {
     id: Association to salesOrder;
     @title : 'Material'
     material: String(20);
     @title : 'Plant'
     plant: String(4);
     @title : 'Quantity'
     quantity: Decimal(18, 2);
     @title : 'Net Value'
     value: Decimal(18,2);

}

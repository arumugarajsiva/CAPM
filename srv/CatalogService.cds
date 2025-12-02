using { ptp.master, ptp.transaction } from '../db/datamodel';

service CatalogService@(path:'/CatalogService') {
    @Capabilities: {Insertable: true, Updatable: true} 
    entity EmployeeSet as projection on master.employee;
    entity AddressSet as projection on master.address;
    entity ProductSet as projection on master.product;
    // entity ProductTextSet as projection on master.prodtext;
    @readonly
    entity BusinessPartnerSet as projection on master.businesspartner;

    entity POs@(title: '{i18n>poHeader}') as projection on transaction.purchaseorder {
        *,
        Items: redirected to POItems
    }

    entity POItems @(title: '{i18n>poItems}') as projection on transaction.poitems {
        *,
        PARENT_KEY: redirected to POs,
        PRODUCT_ID: redirected to ProductSet
    }
}
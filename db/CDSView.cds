namespace ptp;

using { ptp.master, ptp.transaction } from './datamodel';

context CDSView {
    define view![POWorkList] as select from transaction.purchaseorder{
        key PO_ID as ![PurchaseOrder],
            PARTNER_GUID.BP_ID as ![PartnerID],
            PARTNER_GUID.COMPANY_NAME as ![CompanyName],
            GROSS_AMOUNT as ![GrossAmount],
            CURRENCY_CODE as ![CurrencyCode],
            LIFECYCLE_STATUS as ![LifeCycleStatus],
        key Items.PO_ITEM_POS as ![PurchaseOrderItem],
            Items.PRODUCT_ID as ![POProductID],
            Items.PRODUCT_ID.DESCRIPTION as ![ProductDescription],
            PARTNER_GUID.ADDRESS_GUID.CITY as ![City],
            PARTNER_GUID.ADDRESS_GUID.COUNTRY as ![Country],
            Items.GROSS_AMOUNT as ![IemGrossAmount],
            Items.NET_AMOUNT as ![ItemNetAmount],
            Items.TAX_AMOUNT as ![ItemTaxAmount],
            Items.CURRENCY_CODE as ![ItemCurrencyCode]
    };

    define view ![ProductVH] as select from master.product{
        @EndUserText.label:[{
            language: 'EN',
            text: 'Product ID'
        }]
        PRODUCT_ID as ![ProductID],
        @Endusertext.label:[{
            language: 'EN',
            text: 'Product Description'
        }]
        DESCRIPTION as ![ProductDescription]
    };

    define view![ItemView] as select from transaction.poitems{
        PARENT_KEY.PARTNER_GUID.NODE_KEY as ![Partner],
        PRODUCT_ID.NODE_KEY as ![ProductID],
        CURRENCY_CODE as ![CurrencyCode],
        GROSS_AMOUNT as ![GrossAmount],
        NET_AMOUNT as ![NetAmount],
        TAX_AMOUNT as ![TaxAmount],
        PARENT_KEY.OVERALL_STATUS as ![POStatus]
    };

    define view ProductViewSub as select from master.product as prod{
        PRODUCT_ID as ![ProductId],
        texts.DESCRIPTION as ![ProductText],
        (
            select from transaction.poitems as a{
                SUM(GROSS_AMOUNT) as SUM
            } where a.PRODUCT_ID.NODE_KEY = prod.NODE_KEY
        ) as PO_SUM
    };

    define view ![ProductView] as select from master.product
    mixin{
        PO_ORDERS: Association [*] to ItemView on PO_ORDERS.ProductID = $projection.ProductID
    }
    into {
        NODE_KEY as ![ProductID],
        DESCRIPTION,
        CATEGORY as ![Category],
        PRICE as ![Price],
        TYPE_CODE as ![TypeCode],
        SUPPLIER_GUID.BP_ID as ![BPId],
        SUPPLIER_GUID.COMPANY_NAME as ![CompanyName],
        SUPPLIER_GUID.ADDRESS_GUID.CITY as ![City],
        SUPPLIER_GUID.ADDRESS_GUID.COUNTRY as ![Country],

        PO_ORDERS
    };

    define view CProductValue as select from ProductView{
        ProductID,
        Country,
        PO_ORDERS.CurrencyCode,
        sum(PO_ORDERS.GrossAmount) as ![POGrossAmount]
    } group by ProductID, Country, PO_ORDERS.CurrencyCode
}


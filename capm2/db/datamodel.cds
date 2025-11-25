namespace ptp;

using { cuid, temporal } from '@sap/cds/common';
using { ptp.common } from './common';


type Guid : String(40);

context master {
    entity businesspartner {
        key NODE_KEY : Guid;
        BP_ROLE : String(2);
        EMAIL: String(140);
        PHONE_NUMBER: String(10);
        FAX_NUMBER: String(10);
        WED_ADDRESS: String(50);
        ADDRESS_GUID: Association to address;
        BP_ID: String(10);
        COMPANY_NAME: String(40);
    }

    entity address {
        key NODE_KEY: Guid;
        CITY: String(50);
        POSTAL_CODE: String(10);
        STREET: String(50);
        BUILDING: String(50);
        COUNTRY: String(2);
        ADDRESS_TYPE: String(1);
        VAL_START: Date;
        VAL_END: Date;
        LATITUDE: Decimal;
        LONGITUDE: Decimal;
        businesspartner: Association to one businesspartner on businesspartner.ADDRESS_GUID = $self;
    }

    annotate businesspartner with{
        NODE_KEY @title: '{i18n>NODE_KEY}';
        BP_ROLE @title : '{i18n>BP_ROLE}';
    } ;
    
    // entity prodtext {
    //     key NODE_KEY: Guid;
    //         PARENT_KEY: Guid;
    //         LANGUAGE: String(2);
    //         TEXT: String(256);
    // }

    entity product {
        key NODE_KEY: Guid;
            PRODUCT_ID: String(28);
            TYPE_CODE: String(2);
            CATEGORY: String(32);
            DESCRIPTION: localized String(250);
            SUPPLIER_GUID: Association to master.businesspartner;
            TAX_TARIF_CODE: Integer;
            MEASURE_UNIT: String(2);
            WEIGHT_MEASURE: Decimal;
            WEIGHT_UNIT: String(2);
            CURRENCY_CODE: String(4);
            PRICE: Decimal;
            WIDTH: Decimal;
            DEPTH: Decimal;
            HEIGHT: Decimal;
            DIM_UNIT: String(2);
    }

    entity employee: cuid {
        name_First: String(50);
        name_Middle: String(50);
        name_Last: String(50);
        sex: common.Gender;
        language: String(2);
        phoneNumber: common.phoneNumber;
        email: common.email;
        validFrom: Date;
        validTo: Date;
    }
};

context transaction {
    entity purchaseorder: common.Amount {
        key NODE_KEY: Guid;
            PO_ID: String(24);
            PARTNER_GUID: Association to master.businesspartner;
            LIFECYCLE_STATUS: String(1);
            OVERALL_STATUS: String(1);
            Items: Association to many poitems on Items.PARENT_KEY = $self
    }

    entity poitems: common.Amount {
        key NODE_KEY: Guid;
            PARENT_KEY: Association to purchaseorder;
            PO_ITEM_POS: Integer;
            PRODUCT_ID: Association to master.product;
    }
}


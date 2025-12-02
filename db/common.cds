namespace ptp.common;

using { sap, Currency, temporal, managed } from '@sap/cds/common';

type Gender: String(1) enum{
    male = 'M';
    Female = 'F';
    NoDisclosure = 'N';
}

type AmountT: Decimal(15,2)@(
    Semantics.amount.currencyCode: 'CURRENCY_CODE',
    sap.unit: 'CURRENCY_CODE'
);

abstract entity Amount {
    CURRENCY_CODE: String(4);
            GROSS_AMOUNT: AmountT;
            NET_AMOUNT: AmountT;
            TAX_AMOUNT: AmountT;
}
type phoneNumber: String(10)@assert.format : '^[6-9]\d{9}$';
type email: String(100)@assert.format : '^[^\s@]+@[^\s@]+\.[^\s@]+$';

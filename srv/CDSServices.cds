using { ptp.CDSView } from '../db/CDSView';
using { ptp.master, ptp.transaction } from '../db/datamodel';


service CDSServices@(path:'/CDSViews') {
    entity POWorkList as projection on CDSView.POWorkList;
    // entity ProductOrders as projection on CDSView.ProductViewSub;
    @cds.redirection.target
    entity ProductAggregation as projection on CDSView.CProductValue;
    entity ProductOrders as projection on CDSView.ProductViewSub;
}
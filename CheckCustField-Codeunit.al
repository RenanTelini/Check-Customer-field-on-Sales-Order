codeunit 50100 "Check Cust. Field Sales Order"
{
    [EventSubscriber(ObjectType::Table, DataBase::"Sales Header", OnAfterSelltoCustomerNoOnAfterValidate, '', false, false)]
    local procedure CheckCustFieldSalesOrder(var SalesHeader: Record "Sales Header";
        var xSalesHeader: Record "Sales Header")
    begin
        CheckCustomerdOnSalesOrder(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeSendToPosting, '', false, false)]
    local procedure CheckCustFieldOnSalesOrder(var SalesHeader: Record "Sales Header";
        var IsSuccess: Boolean; var IsHandled: Boolean; PostingCodeunitID: Integer)
    begin
        CheckCustomerdOnSalesOrder(SalesHeader);
    end;

    local procedure CheckCustomerdOnSalesOrder(SalesHeader: Record "Sales Header")
    var
        lrCustomer: Record Customer;
        ltxterror: label 'This customer is not allowed to be used on Sales Orders. Please check the "%1" field on the Customer Card.';
    begin
        if lrCustomer.Get(SalesHeader."Sell-to Customer No.") then begin
            if not lrCustomer."Use this customer" then begin
                Error(ltxterror, lrCustomer.FieldCaption("Use this customer"));
            end;
        end;
    end;
}
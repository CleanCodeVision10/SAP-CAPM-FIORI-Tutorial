using bookshop from '../db/schema';

service CatalogService @(requires: 'authenticated-user') {
  @cds.redirection.target
  @odata.draft.enabled
  entity Books @(restrict: [
    {
      grant: ['READ'],
      to   : 'Viewer'
    },
    {
      grant: ['*'],
      to   : 'Admin'
    }
  ])                      as projection on bookshop.Books
    actions {
      @(restrict: [{
        grant: 'EXECUTE',
        to   : 'Admin'
      }])
      // This is the bound action.
      // It takes a percentage and returns the updated Book.
      action applyDiscount( @title: 'Discount Percent' discountPercent: Integer) returns Books;
    };

  entity Language         as projection on bookshop.Language;

  entity ExpensiveBooks   as projection on bookshop.ExpensiveBooks;
  entity Genres @readonly as projection on bookshop.Genres;
}

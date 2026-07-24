using bookshop from '../db/schema';

service CatalogService {
  @cds.redirection.target
  @odata.draft.enabled
  entity Books          as projection on bookshop.Books;

  entity Language       as projection on bookshop.Language;

  entity ExpensiveBooks as projection on bookshop.ExpensiveBooks;
  entity Genres         as projection on bookshop.Genres;
}

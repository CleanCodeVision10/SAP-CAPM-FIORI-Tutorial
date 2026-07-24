namespace bookshop;

using {cuid} from '@sap/cds/common';


entity Books : cuid {
    title  : String(100);
    author : String(100);
    price  : Decimal(10, 2);
    genre  : Association to Genres;
    lang   : Composition of many Language
                 on lang.parent = $self;

}

entity Genres : cuid {
    name : String(50); // e.g., 'Sci-Fi', 'Fantasy'
}

entity Language : cuid {
    lang   : String(100);
    parent : Association to Books;
}

view ExpensiveBooks as
    select from Books {
        ID,
        author,

        @description: 'Book Name'
        title as bookTitle,

        @description: 'Discounted Price'
        cast(
            price * 0.9 as Decimal(10, 2)
        )     as discountedPrice
    }
    where
        price > 100.00;

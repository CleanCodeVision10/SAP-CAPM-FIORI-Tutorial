using CatalogService as service from '../../srv/cat-service';

annotate service.Books with @(
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'title',
                Value: title,
            },
            {
                $Type: 'UI.DataField',
                Label: 'author',
                Value: author,
            },
            {
                $Type: 'UI.DataField',
                Label: 'price',
                Value: price,
            },
        ],
    },

    UI.Facets                    : [
        // 1. The auto-generated facet for the main book details
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'GeneratedFacet1',
            Label : 'General Information',
            Target: '@UI.FieldGroup#GeneratedGroup',
        },
        // 2. THE MISSING PIECE: The facet to display the child Languages table
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'LanguageFacet',
            Label : 'Available Languages',
            Target: 'lang/@UI.LineItem',
        }
    ],

    UI.LineItem                  : [
        {
            $Type: 'UI.DataField',
            Label: 'Title',
            Value: title,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Author',
            Value: author,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Price',
            Value: price,
        },
    ],

    UI.SelectionFields           : [

        title,

        author,

        price
    ],
    UI.HeaderInfo                : {
        TypeName      : 'Book',
        TypeNamePlural: 'Books',
        Title         : {
            $Type: 'UI.DataField',
            Value: title
        }
    }

);

using CatalogService as service from '../../srv/cat-service';

// -----------------------------------------------------------
// 1. ANNOTATIONS FOR BOOKS (Main Entity)
// -----------------------------------------------------------
annotate service.Books with @(

    // --- Header Information ---
    // This defines the title and labels used globally for this entity.
    // It appears in the List Report table header ("Books (10)") and
    // the Object Page header title (e.g., displaying the book's actual title).
    UI.HeaderInfo                : {
        TypeName      : 'Book',
        // Singular name
        TypeNamePlural: 'Books',
        // Plural name (used above the list report table)
        Title         : {
            $Type: 'UI.DataField',
            Value: title // The dynamic value to show as the main title on the Object Page
        }
    },

    // --- Selection Fields (Filter Bar) ---
    // This array creates the filter input fields at the very top of your List Report.
    // Users will be able to search for books by title, author, and price.
    UI.SelectionFields           : [
        title,
        author,
        price
    ],

    // --- Visualizations (Data Points) ---
    // A DataPoint is a reusable visual component. Instead of just showing raw text,
    // this specific annotation tells Fiori to render the 'price' as a Progress Indicator
    // (out of a target value of 100). You can reference this inside a LineItem or HeaderFacet.
    UI.DataPoint #price          : {
        Value        : price,
        Visualization: #Progress,
        TargetValue  : 2000,
    },

    // --- Main Table Columns (List Report) ---
    // The LineItem annotation defines the columns of the main table on the List Report page.
    // The order of elements in this array dictates the order of columns left-to-right.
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
            $Type : 'UI.DataFieldForAnnotation',
            Label : 'Price',
            Target: '@UI.DataPoint#price'
        },
        // Action Button Configuration:
        // $Type 'UI.DataFieldForAction' renders as a clickable button in the table toolbar
        // or inside the row itself. It triggers the 'applyDiscount' function/action
        // defined in your CAP Node.js backend logic.
        {
            $Type : 'UI.DataFieldForAction',
            Action: 'CatalogService.applyDiscount',
            Label : 'Apply Discount'
        }
    ],

    // --- Object Page Header Actions ---
    // The Identification annotation defines the core actions for an entity.
    // In Fiori Elements, these render as buttons in the top-right header of the Object Page.
    UI.Identification            : [{
        $Type : 'UI.DataFieldForAction',
        Action: 'CatalogService.applyDiscount',
        Label : 'Apply Discount'
    }],

    // --- Object Page Form Fields ---
    // A FieldGroup is a logical collection of fields. By itself, it doesn't display anywhere.
    // It acts as a template that you will "call" or reference later in the Facets section
    // to build a form structure on the Object Page.
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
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
    },

    // --- Object Page Layout (Facets) ---
    // Facets define the actual layout (tabs or sections) on the Object Page.
    // Every ReferenceFacet points to a Target (like a FieldGroup for a form, or a LineItem for a table).
    UI.Facets                    : [
        // Section 1: A form containing the book's general details.
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'GeneratedFacet1',
            Label : 'General Information',
            // The title of the tab/section
            Target: '@UI.FieldGroup#GeneratedGroup',
        // Points to the FieldGroup defined above
        },
        // Section 2: A table displaying the related languages.
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'LanguageFacet',
            Label : 'Available Languages',
            // Notice the path 'lang/': This assumes 'Books' has an association/composition
            // called 'lang' pointing to the Language entity. It fetches the @UI.LineItem
            // defined inside the Language annotations below to draw a table here.
            Target: 'lang/@UI.LineItem',
        }
    ]
);

// -----------------------------------------------------------
// 2. ANNOTATIONS FOR LANGUAGES (Child Entity)
// -----------------------------------------------------------
// This defines how the Language data behaves when viewed on its own,
// or when embedded in the Book's Object Page (via the lang/@UI.LineItem facet above).
annotate service.Language with @(UI: {
    HeaderInfo      : {
        TypeName      : 'Language',
        TypeNamePlural: 'Languages',
        Title         : {
            $Type: 'UI.DataField',
            Value: lang
        }
    },

    // This is the table structure used when the Books Object Page
    // renders the "Available Languages" section.
    LineItem        : [{
        Value: lang,
        Label: 'Language Code / Name'
    }],

    // A simple form group for the Language entity's own Object Page
    FieldGroup #Main: {Data: [{Value: lang}]},

    // The layout for the Language entity's own Object Page (if navigated to directly)
    Facets          : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet3',
        Label : 'Language Object',
        Target: '@UI.FieldGroup#Main',
    }]
});

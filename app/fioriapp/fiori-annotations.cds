using CatalogService as service from '../../srv/cat-service';

annotate service.Language with @(UI: {
    LineItem        : [{
        Value: lang,
        Label: 'Language Code / Name'
    }],
    // Adding FieldGroup helps Fiori recognize editable fields in forms/tables
    FieldGroup #Main: {Data: [{Value: lang}]},

    Facets          : [
                       // 1. The auto-generated facet for the main book details
                      {
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet3',
        Label : 'Language Object',
        Target: '@UI.FieldGroup#Main',
    }],

    HeaderInfo      : {
        TypeName      : 'Language',
        TypeNamePlural: 'Languages',
        Title         : {
            $Type: 'UI.DataField',
            Value: lang
        }
    }
});

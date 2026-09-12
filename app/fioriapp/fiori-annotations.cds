using CatalogService as service from '../../srv/cat-service';
using from './annotations';

// -----------------------------------------------------------
// 3. SIDE EFFECTS (UI REFRESH TRIGGERS)
// -----------------------------------------------------------
annotate service.Books with actions {
    applyDiscount @(Common.SideEffects: {TargetProperties: ['in/price']});
};

// annotate service.Language with @(UI: {
//     LineItem        : [{
//         Value: lang,
//         Label: 'Language Code / Name'
//     }],
//     // Adding FieldGroup helps Fiori recognize editable fields in forms/tables
//     FieldGroup #Main: {Data: [{Value: lang}]},

//     Facets          : [
//                        // 1. The auto-generated facet for the main book details
//                       {
//         $Type : 'UI.ReferenceFacet',
//         ID    : 'GeneratedFacet3',
//         Label : 'Language Object',
//         Target: '@UI.FieldGroup#Main',
//     }],

//     HeaderInfo      : {
//         TypeName      : 'Language',
//         TypeNamePlural: 'Languages',
//         Title         : {
//             $Type: 'UI.DataField',
//             Value: lang
//         }
//     }
// });
// annotate service.Books with @(
//     UI.DataPoint #price : {
//         Value : price,
//         Visualization : #Progress,
//         TargetValue : 100,
//     },
//     UI.LineItem : [
//         {
//             $Type : 'UI.DataField',
//             Label : 'Title',
//             Value : title,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'Author',
//             Value : author,
//         },
//         {
//             $Type : 'UI.DataField',
//             Label : 'Price',
//             Value : price,
//         },
//     ],
// );
annotate service.Language with @(
    UI.FieldGroup #Main : {
        Data : [
            {
                $Type : 'UI.DataField',
                Value : lang,
            },
        ],
    }
);


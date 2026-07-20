// Catalog service ko import karke "service" assign karo
using LibrarySrv as service from '../../srv/catalogsrv';

// BooksSet entity ke liye Fiori Elements UI metadata define karna
annotate service.BooksSet with @(

// Object Page ke General Information section me dikhne wale fields define kro
    UI.FieldGroup #GeneratedGroup : {

  //Book ka title, author, price, published date aur digital copy ke fields define karo      
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'title',
                Value : title,
            },
            {
                $Type : 'UI.DataField',
                Label : 'author',
                Value : author,
            },
            {
                $Type : 'UI.DataField',
                Label : 'price',
                Value : price,
            },
            {
                $Type : 'UI.DataField',
                Label : 'publishedDate',
                Value : publishedDate,
            },
            {
                $Type : 'UI.DataField',
                Label : 'digitalCopy',
                Value : digitalCopy,
            },
        ],
    },

// Object Page me section create karo aur usko Field Group se bind karo
    UI.Facets : [
        

 // General Information naam ka section banao aur GeneratedGroup
 // fields display karo
  
    {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],


// List Report table me dikhne wale columns define karo
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'title',
            Value : title,
        },
        {
            $Type : 'UI.DataField',
            Label : 'author',
            Value : author,
        },
        {
            $Type : 'UI.DataField',
            Label : 'price',
            Value : price,
        },
        {
            $Type : 'UI.DataField',
            Label : 'publishedDate',
            Value : publishedDate,
        },
        {
            $Type : 'UI.DataField',
            Label : 'digitalCopy',
            Value : digitalCopy,
        },
    ],
);


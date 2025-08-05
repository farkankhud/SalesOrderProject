using MyService as service from '../../srv/sales-srv';
annotate service.soHeader with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : soNumber,
            },
            {
                $Type : 'UI.DataField',
                Value : soDate,
            },
            {
                $Type : 'UI.DataField',
                Value : salesOrg,
            },
            {
                $Type : 'UI.DataField',
                Value : soType,
            },
            {
                $Type : 'UI.DataField',
                Value : customer,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : soNumber,
        },
        {
            $Type : 'UI.DataField',
            Value : soDate,
        },
        {
            $Type : 'UI.DataField',
            Value : salesOrg,
        },
        {
            $Type : 'UI.DataField',
            Value : soType,
        },
        {
            $Type : 'UI.DataField',
            Value : customer,
        },
    ],
);


using { zstu as studb } from '../db/z1student.cds';
service z1student_srv {
    @odata.draft.enabled
    entity students as projection on studb.student
    actions {
        action myaction() returns String;
        action mycopy() returns String;
    }
}
annotate z1student_srv.students with @UI.LineItem :[
    { position: 10, Label: 'Student ID', importance: #High,Value: stuid },
    { position: 20, Label: 'Name', importance: #High,Value: stuname },
    { position: 30, Label: 'Age', importance: #Medium,Value: age },
    { position: 40, Label: 'Gender', importance: #Medium,Value: gender },
    { position: 50, Label: 'Skills', importance: #Low,Value: skills },
    { position: 60, Label: 'Status', importance: #Low,Value: status },
    {
        Label: 'Action',
        $Type : 'UI.DataFieldForAction',
        Action: 'z1student_srv.myaction',

    },
    {
        Label: 'Copy',
        $Type : 'UI.DataFieldForAction',
        Action: 'z1student_srv.mycopy',

    }
];

annotate z1student_srv.students with @UI.Identification :[
    { position: 10, Label: 'Student ID', importance: #High,Value: stuid },
    { position: 20, Label: 'Name', importance: #High,Value: stuname },
    { position: 30, Label: 'Age', importance: #Medium,Value: age },
    { position: 40, Label: 'Gender', importance: #Medium,Value: gender },
    { position: 50, Label: 'Skills', importance: #Low,Value: skills },
    { position: 60, Label: 'Status', importance: #Low,Value: status }
];

annotate z1student_srv.students with @UI.Facets :[
    {
        $Type: 'UI.ReferenceFacet',
        Label:'Stduent details',
        Target: '@UI.Identification'
    }
];
    
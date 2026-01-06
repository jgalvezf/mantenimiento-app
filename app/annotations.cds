using { reg_incidencias_mantSrv } from '../srv/service.cds';

annotate reg_incidencias_mantSrv.Incidents with @UI.HeaderInfo: { TypeName: 'Incident', TypeNamePlural: 'Incidents', Title: { Value: incidentsID } };
annotate reg_incidencias_mantSrv.Incidents with {
  ID @UI.Hidden @Common.Text: { $value: incidentsID, ![@UI.TextArrangement]: #TextOnly }
};
annotate reg_incidencias_mantSrv.Incidents with @UI.Identification: [{ Value: incidentsID }];
annotate reg_incidencias_mantSrv.Incidents with {
  equipment @Common.ValueList: {
    CollectionPath: 'Equipments',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: equipment_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'equipmentId'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'description'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'locationText'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate reg_incidencias_mantSrv.Incidents with {
  incidentsID @title: 'ID';
  incidentNo @title: 'Incident Number';
  description @title: 'Description';
  latitude @title: 'Latitude';
  longitude @title: 'Longitude';
  incidentType @title: 'Incident Type';
  priority @title: 'Priority';
  status @title: 'Status';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate reg_incidencias_mantSrv.Incidents with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: incidentsID },
 { $Type: 'UI.DataField', Value: incidentNo },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: latitude },
 { $Type: 'UI.DataField', Value: longitude },
 { $Type: 'UI.DataField', Value: incidentType },
 { $Type: 'UI.DataField', Value: priority },
 { $Type: 'UI.DataField', Value: status },
    { $Type: 'UI.DataField', Label: 'Equipment', Value: equipment_ID }
];

annotate reg_incidencias_mantSrv.Incidents with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: incidentsID },
 { $Type: 'UI.DataField', Value: incidentNo },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: latitude },
 { $Type: 'UI.DataField', Value: longitude },
 { $Type: 'UI.DataField', Value: incidentType },
 { $Type: 'UI.DataField', Value: priority },
 { $Type: 'UI.DataField', Value: status },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy },
    { $Type: 'UI.DataField', Label: 'Equipment', Value: equipment_ID }
  ]
};

annotate reg_incidencias_mantSrv.Incidents with {
  equipment @Common.Text: { $value: equipment.equipmentId, ![@UI.TextArrangement]: #TextOnly }
};

annotate reg_incidencias_mantSrv.Incidents with {
  attachments @Common.Label: 'Attachments';
  incidentUpdates @Common.Label: 'Incident Updates';
  equipment @Common.Label: 'Equipment'
};

annotate reg_incidencias_mantSrv.Incidents with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' },
  { $Type : 'UI.ReferenceFacet', ID : 'Attachments', Target : 'attachments/@UI.LineItem' },
  { $Type : 'UI.ReferenceFacet', ID : 'IncidentUpdates', Target : 'incidentUpdates/@UI.LineItem' }
];

annotate reg_incidencias_mantSrv.Incidents with @UI.SelectionFields: [
  equipment_ID
];

annotate reg_incidencias_mantSrv.Equipments with @UI.HeaderInfo: { TypeName: 'Equipment', TypeNamePlural: 'Equipments', Title: { Value: equipmentId } };
annotate reg_incidencias_mantSrv.Equipments with {
  ID @UI.Hidden @Common.Text: { $value: equipmentId, ![@UI.TextArrangement]: #TextOnly }
};
annotate reg_incidencias_mantSrv.Equipments with @UI.Identification: [{ Value: equipmentId }];
annotate reg_incidencias_mantSrv.Equipments with {
  equipmentId @title: 'Equipment ID';
  description @title: 'Description';
  locationText @title: 'Location';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate reg_incidencias_mantSrv.Equipments with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: equipmentId },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: locationText }
];

annotate reg_incidencias_mantSrv.Equipments with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: equipmentId },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: locationText },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate reg_incidencias_mantSrv.Equipments with {
  incidents @Common.Label: 'Incidents'
};

annotate reg_incidencias_mantSrv.Equipments with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate reg_incidencias_mantSrv.Equipments with @UI.SelectionFields: [
  equipmentId
];

annotate reg_incidencias_mantSrv.Attachments with @UI.HeaderInfo: { TypeName: 'Attachment', TypeNamePlural: 'Attachments', Title: { Value: attachmentsID } };
annotate reg_incidencias_mantSrv.Attachments with {
  ID @UI.Hidden @Common.Text: { $value: attachmentsID, ![@UI.TextArrangement]: #TextOnly }
};
annotate reg_incidencias_mantSrv.Attachments with @UI.Identification: [{ Value: attachmentsID }];
annotate reg_incidencias_mantSrv.Attachments with {
  incident @Common.ValueList: {
    CollectionPath: 'Incidents',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: incident_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'incidentsID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'incidentNo'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'description'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'latitude'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'longitude'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'incidentType'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'priority'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'status'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate reg_incidencias_mantSrv.Attachments with {
  attachmentsID @title: 'ID';
  fileName @title: 'File Name';
  mimeType @title: 'MIME Type';
  fileSize @title: 'File Size';
  content @title: 'Content';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate reg_incidencias_mantSrv.Attachments with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: attachmentsID },
 { $Type: 'UI.DataField', Value: fileName },
 { $Type: 'UI.DataField', Value: mimeType },
 { $Type: 'UI.DataField', Value: fileSize },
 { $Type: 'UI.DataField', Value: content }
];

annotate reg_incidencias_mantSrv.Attachments with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: attachmentsID },
 { $Type: 'UI.DataField', Value: fileName },
 { $Type: 'UI.DataField', Value: mimeType },
 { $Type: 'UI.DataField', Value: fileSize },
 { $Type: 'UI.DataField', Value: content },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate reg_incidencias_mantSrv.Attachments with {
  incident @Common.Text: { $value: incident.incidentsID, ![@UI.TextArrangement]: #TextOnly }
};

annotate reg_incidencias_mantSrv.Attachments with {
  incident @Common.Label: 'Incident'
};

annotate reg_incidencias_mantSrv.Attachments with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate reg_incidencias_mantSrv.Attachments with @UI.SelectionFields: [
  incident_ID
];

annotate reg_incidencias_mantSrv.IncidentUpdates with @UI.HeaderInfo: { TypeName: 'Incident Update', TypeNamePlural: 'Incident Updates', Title: { Value: incidentUpdatesID } };
annotate reg_incidencias_mantSrv.IncidentUpdates with {
  ID @UI.Hidden @Common.Text: { $value: incidentUpdatesID, ![@UI.TextArrangement]: #TextOnly }
};
annotate reg_incidencias_mantSrv.IncidentUpdates with @UI.Identification: [{ Value: incidentUpdatesID }];
annotate reg_incidencias_mantSrv.IncidentUpdates with {
  incident @Common.ValueList: {
    CollectionPath: 'Incidents',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: incident_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'incidentsID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'incidentNo'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'description'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'latitude'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'longitude'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'incidentType'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'priority'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'status'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate reg_incidencias_mantSrv.IncidentUpdates with {
  incidentUpdatesID @title: 'ID';
  oldStatus @title: 'Old Status';
  newStatus @title: 'New Status';
  comment @title: 'Comment';
  changedAt @title: 'Changed At';
  changedBy @title: 'Changed By';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate reg_incidencias_mantSrv.IncidentUpdates with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: incidentUpdatesID },
 { $Type: 'UI.DataField', Value: oldStatus },
 { $Type: 'UI.DataField', Value: newStatus },
 { $Type: 'UI.DataField', Value: comment },
 { $Type: 'UI.DataField', Value: changedAt },
 { $Type: 'UI.DataField', Value: changedBy }
];

annotate reg_incidencias_mantSrv.IncidentUpdates with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: incidentUpdatesID },
 { $Type: 'UI.DataField', Value: oldStatus },
 { $Type: 'UI.DataField', Value: newStatus },
 { $Type: 'UI.DataField', Value: comment },
 { $Type: 'UI.DataField', Value: changedAt },
 { $Type: 'UI.DataField', Value: changedBy },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate reg_incidencias_mantSrv.IncidentUpdates with {
  incident @Common.Text: { $value: incident.incidentsID, ![@UI.TextArrangement]: #TextOnly }
};

annotate reg_incidencias_mantSrv.IncidentUpdates with {
  incident @Common.Label: 'Incident'
};

annotate reg_incidencias_mantSrv.IncidentUpdates with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate reg_incidencias_mantSrv.IncidentUpdates with @UI.SelectionFields: [
  incident_ID
];


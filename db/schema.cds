namespace reg_incidencias_mant;

using
{
    cuid,
    managed
}
from '@sap/cds/common';

entity Incidents : cuid, managed
{
    incidentsID : String
        @mandatory;
    incidentNo : String(50);
    description : String(500);
    latitude : Decimal(9,6);
    longitude : Decimal(9,6);
    user : Association to one reg_incidencias_mant.User on user.codigo_usuario = $self.user.codigo_usuario;
    incidentType : Association to one reg_incidencias_mant.IncidentType;
    priority : Association to one reg_incidencias_mant.IncidentPriority;
    status : Association to one reg_incidencias_mant.IncidentStatus;
    attachments : Composition of many reg_incidencias_mant.Attachments on attachments.incident = $self;
    incidentUpdates : Composition of many reg_incidencias_mant.IncidentUpdates on incidentUpdates.incident = $self;
    equipment : Association to one reg_incidencias_mant.Equipments;
}

annotate Incidents with @assert.unique :
{
    incidentsID : [ incidentsID ],
};

entity Equipments : cuid, managed
{
    equipmentId : String(50)
        @mandatory;
    description : String(200);
    locationText : String(100);
    incidents : Association to many reg_incidencias_mant.Incidents on incidents.equipment = $self;
}

annotate Equipments with @assert.unique :
{
    equipmentId : [ equipmentId ],
};

entity Attachments : cuid, managed
{
    attachmentsID : String
        @mandatory;
    fileName : String(100);
    mimeType : String(50);
    fileSize : Integer;
    content : LargeBinary;
    incident : Association to one reg_incidencias_mant.Incidents;
}

annotate Attachments with @assert.unique :
{
    attachmentsID : [ attachmentsID ],
};

entity IncidentUpdates : cuid, managed
{
    incidentUpdatesID : String
        @mandatory;
    oldStatus : String(20);
    newStatus : String(20);
    comment : String(500);
    changedAt : Timestamp;
    changedBy : Association to one reg_incidencias_mant.User on changedBy.codigo_usuario = $self.changedBy.codigo_usuario;
    incident : Association to one reg_incidencias_mant.Incidents;
}

annotate IncidentUpdates with @assert.unique :
{
    incidentUpdatesID : [ incidentUpdatesID ],
};

entity IncidentStatus
{
    key code : String(20)
        @key;
    label : String(60);
    isFinal : Boolean default false;
}

entity IncidentPriority
{
    key code : String(20)
        @key;
    label : String(60);
    sortOrder : Integer;
}

entity IncidentType
{
    key code : String(20)
        @key;
    label : String(60);
    sortOrder : Integer;
}

entity User
{
    key codigo_usuario : String(50)
        @mandatory;
    codigo_empleado : String(50);
    nombre : String(100);
    apellido : String(100);
    email : String(100);
    celular : String(30);
    empresa : String(100);
    area : String(100);
    cargo : String(100);
    incidentUpdates : Association to many reg_incidencias_mant.IncidentUpdates on incidentUpdates.changedBy = $self;
}
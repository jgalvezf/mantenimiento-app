using { reg_incidencias_mant as my } from '../db/schema.cds';

@path: '/service/reg_incidencias_mant'
@requires: 'authenticated-user'
service reg_incidencias_mantSrv {
  @odata.draft.enabled
  entity Incidents as projection on my.Incidents;
  @odata.draft.enabled
  entity Equipments as projection on my.Equipments;
  entity Attachments as projection on my.Attachments;
  entity IncidentUpdates as projection on my.IncidentUpdates;

  entity IncidentStatus as projection on my.IncidentStatus;
  entity IncidentPriority as projection on my.IncidentPriority;
  entity IncidentType as projection on my.IncidentType;

  entity User as projection on my.User;
}
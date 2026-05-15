
using { my.db as db } from '../db/schema';

service DatabaseService @(requires: 'BackendUser'){

  entity Users as projection on db.Users;
  entity Identifications as projection on db.Identifications;

  action processData(
    externalID : String,
    name    : String,
    email : String
  ) returns String;

}

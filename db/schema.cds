namespace my.db;

using { cuid, managed } from '@sap/cds/common';

entity Users : cuid, managed {
    externalID : String(8);
    name    : String(100);
    email : String(100);
    
  identifications : Composition of many Identifications on identifications.user = $self;

}

entity Identifications : cuid, managed {
  type   : String;
  number : String;

  user : Association to Users;
}

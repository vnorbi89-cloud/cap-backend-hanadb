const cds = require('@sap/cds');

module.exports = (srv) => {

  const { Users } = cds.entities;

  srv.on('processData', async (req) => {

    const { externalID, name, email } = req.data;

    console.log('Incoming:', externalID, name, email);

    // ✅ Insert into DB
    await INSERT.into(Users).entries({
      externalID,
      name,
      email
    });

    return `User ${name} stored successfully`;
  });

  
  srv.after('READ', 'Users', (data) => {
    data.forEach(user => {
      user.name = user.name.toUpperCase();
    });
  });

};


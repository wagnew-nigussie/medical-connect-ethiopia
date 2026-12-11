// seeds/01_reference.js
exports.seed = async (knex) => {
  // Truncate all data tables in FK-safe order (CASCADE handles dependencies)
  await knex.raw(`
    TRUNCATE TABLE
      appointment_status_history,
      reviews,
      complaints,
      notifications,
      doctor_time_off,
      doctor_availability,
      facility_closures,
      facility_hours,
      services,
      departments,
      facility_documents,
      doctor_documents,
      facility_administrators,
      doctor_facilities,
      appointments,
      facilities,
      patients,
      users,
      refresh_tokens,
      otp_codes,
      cities,
      regions,
      specialties
    RESTART IDENTITY CASCADE
  `);

  const [addis] = await knex('regions').insert({ name: 'Addis Ababa' }).returning('*');
  const [oromia] = await knex('regions').insert({ name: 'Oromia' }).returning('*');

  await knex('cities').insert([
    { name: 'Addis Ababa', region_id: addis.id },
    { name: 'Adama', region_id: oromia.id },
    { name: 'Bishoftu', region_id: oromia.id },
  ]);

  await knex('specialties').insert([
    { name: 'General Practitioner' },
    { name: 'Cardiology' },
    { name: 'Pediatrics' },
    { name: 'Dermatology' },
    { name: 'Obstetrics & Gynecology' },
  ]);
};
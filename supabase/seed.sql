-- GENERATED FILE — do not edit by hand. Run `npm run seed:generate`.
-- 100% fictitious demo data.

insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('00000000-0000-0000-0000-000000000000', '6dc79c14-e182-48cf-98fa-030a904c9b13', 'authenticated', 'authenticated', 'admin@demo.example',
  extensions.crypt('demo-password', extensions.gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', '{"full_name":"Demo Admin"}'::jsonb, now(), now(), '', '', '', '');
insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
values (gen_random_uuid(), '6dc79c14-e182-48cf-98fa-030a904c9b13', '6dc79c14-e182-48cf-98fa-030a904c9b13', '{"sub":"6dc79c14-e182-48cf-98fa-030a904c9b13","email":"admin@demo.example"}'::jsonb, 'email', now(), now(), now());
update public.profiles set role = 'admin' where id = '6dc79c14-e182-48cf-98fa-030a904c9b13';
insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('00000000-0000-0000-0000-000000000000', '6ca67a66-cd49-4cd9-8bb9-dbb09daf0394', 'authenticated', 'authenticated', 'restricted@demo.example',
  extensions.crypt('demo-password', extensions.gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', '{"full_name":"Demo Restricted"}'::jsonb, now(), now(), '', '', '', '');
insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
values (gen_random_uuid(), '6ca67a66-cd49-4cd9-8bb9-dbb09daf0394', '6ca67a66-cd49-4cd9-8bb9-dbb09daf0394', '{"sub":"6ca67a66-cd49-4cd9-8bb9-dbb09daf0394","email":"restricted@demo.example"}'::jsonb, 'email', now(), now(), now());
update public.profiles set role = 'restricted' where id = '6ca67a66-cd49-4cd9-8bb9-dbb09daf0394';
insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('00000000-0000-0000-0000-000000000000', 'feeb3bfe-ef99-42a1-899f-912600c0ff32', 'authenticated', 'authenticated', 'general@demo.example',
  extensions.crypt('demo-password', extensions.gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', '{"full_name":"Demo General"}'::jsonb, now(), now(), '', '', '', '');
insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
values (gen_random_uuid(), 'feeb3bfe-ef99-42a1-899f-912600c0ff32', 'feeb3bfe-ef99-42a1-899f-912600c0ff32', '{"sub":"feeb3bfe-ef99-42a1-899f-912600c0ff32","email":"general@demo.example"}'::jsonb, 'email', now(), now(), now());
update public.profiles set role = 'general' where id = 'feeb3bfe-ef99-42a1-899f-912600c0ff32';
insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('00000000-0000-0000-0000-000000000000', '86065825-1a24-4911-92b4-15cfe73415eb', 'authenticated', 'authenticated', 'pending@demo.example',
  extensions.crypt('demo-password', extensions.gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', '{"full_name":"Demo Pending"}'::jsonb, now(), now(), '', '', '', '');
insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
values (gen_random_uuid(), '86065825-1a24-4911-92b4-15cfe73415eb', '86065825-1a24-4911-92b4-15cfe73415eb', '{"sub":"86065825-1a24-4911-92b4-15cfe73415eb","email":"pending@demo.example"}'::jsonb, 'email', now(), now(), now());
update public.profiles set role = 'pending' where id = '86065825-1a24-4911-92b4-15cfe73415eb';

update public.instance_settings set default_locale = 'en', membership_fee_amount = 25, membership_fee_months = 12,
  short_name = 'Demo Families', legal_name = 'Demo Families Association (fictitious)', tax_id = 'G00000000',
  contact_email = 'info@demo.example',
  bank_details = 'Account holder: Demo Families Association
Bank: Example Bank (fictitious)
IBAN: XX00 0000 0000 0000 0000 0000
Bizum: not available in the demo';
insert into public.regions (id, code, name) values ('9db52bec-0a21-44b8-b5e7-bef62f66d632', 'north', '{"en":"Northern District","es":"Distrito Norte","ca-valencia":"Districte Nord"}'::jsonb);
insert into public.regions (id, code, name) values ('3346f9f7-927b-44fd-8890-c00d2ae891c8', 'central', '{"en":"Central District","es":"Distrito Centro","ca-valencia":"Districte Centre"}'::jsonb);
insert into public.regions (id, code, name) values ('7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'south', '{"en":"Southern District","es":"Distrito Sur","ca-valencia":"Districte Sud"}'::jsonb);
insert into public.special_zones (id, code, name, description) values ('d6f51486-5124-44b2-9b87-03e3e0a30fc6', 'emergency', '{"en":"Emergency-affected area","es":"Zona afectada por emergencia","ca-valencia":"Zona afectada per emergència"}'::jsonb, '{"en":"Families living in an area affected by a natural disaster.","es":"Familias que viven en una zona afectada por una catástrofe natural.","ca-valencia":"Famílies que viuen en una zona afectada per una catàstrofe natural."}'::jsonb);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('c2d1e0ae-90b5-4113-840c-a709d8a4c196', 'A', '{"en":"Economic hardship","es":"Dificultad económica","ca-valencia":"Dificultat econòmica"}'::jsonb, '#FFF2CC', false, 0);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('a3cfff14-d62b-4568-a27d-27e0d0871b8d', 'B', '{"en":"Housing","es":"Vivienda","ca-valencia":"Habitatge"}'::jsonb, '#DDEBF7', false, 1);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('4420b045-e331-43bc-921b-b93dd8f39006', 'C', '{"en":"Employment and training","es":"Empleo y formación","ca-valencia":"Ocupació i formació"}'::jsonb, '#E2EFDA', false, 2);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('c74430f8-f07b-4017-96a0-e2d89c6c3783', 'D', '{"en":"Education and childcare","es":"Educación y conciliación","ca-valencia":"Educació i conciliació"}'::jsonb, '#FCE4D6', false, 3);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('1c42c041-07a5-4875-8633-53bf26ddbd5c', 'E', '{"en":"Legal advice","es":"Asesoría legal","ca-valencia":"Assessoria legal"}'::jsonb, '#EDEDED', false, 4);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('cbf54daf-7c8f-4984-98fe-345caaf17c0b', 'F', '{"en":"Health and care needs","es":"Salud y cuidados","ca-valencia":"Salut i cures"}'::jsonb, '#F4CCCC', true, 5);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('cd0172dc-7dbd-4579-937c-66c4eaa1b0b5', 'G', '{"en":"Violence and protection","es":"Violencia y protección","ca-valencia":"Violència i protecció"}'::jsonb, '#F4CCCC', true, 6);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('20cc3688-2410-4982-839e-f209556c065c', 'Ayuntamiento de Pamplona', 'city_council', 'Pamplona', '3346f9f7-927b-44fd-8890-c00d2ae891c8', array['+34 600 030 805'],
  array['info.1@example.org'], 'https://org1.example.org', 'Apartamento Octavio Rojas Márquez s/n.');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('20cc3688-2410-4982-839e-f209556c065c', 'Gregorio Quesada Yáñez', 'Coordinador de Implementación Regional', array['+34 600 071 310'], array['gregorio.quesada.yanez63@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('3e761c7a-70fd-4be0-9462-05f01680c4ec', 'Servicios Sociales Pamplona', 'social_services', 'Pamplona', '9db52bec-0a21-44b8-b5e7-bef62f66d632', array['+34 600 060 884'],
  array['info.2@example.org'], 'https://org2.example.org', 'Manzana Jacobo, 8');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('3e761c7a-70fd-4be0-9462-05f01680c4ec', 'Ramona Delacrúz Aguirre', 'Administrador de Tácticas Regional', array['+34 600 074 546'], array['ramona.delacruz.aguirre49@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('6ae3fccb-201a-4cef-880d-0c51acbb14b9', 'Asociación Familias Unidas de Jerez de la Frontera', 'association', 'Jerez de la Frontera', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', array['+34 600 089 949'],
  array['info.3@example.org'], 'https://org3.example.org', 'Paseo Eduardo 9');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('6ae3fccb-201a-4cef-880d-0c51acbb14b9', 'Ester Leal Bueno', 'Planificador de Interacciones Director', array['+34 600 051 932'], array['ester.leal.bueno4@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('6ae3fccb-201a-4cef-880d-0c51acbb14b9', 'Gabriela Valentín Villagómez', 'Ejecutivo de Funcionalidad Central', array['+34 600 003 307'], array['gabriela.valentin.villagomez15@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('d488f348-2abc-4359-be7e-b7001faddd31', 'Peña Montéz, Bonilla Calvillo y Mares Dávila Asociados', 'partner_company', 'Elche', '3346f9f7-927b-44fd-8890-c00d2ae891c8', array['+34 600 058 332'],
  array['info.4@example.org'], 'https://org4.example.org', 'Vía Jorge Luis, 62');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('d488f348-2abc-4359-be7e-b7001faddd31', 'Rosario Nieves Carrasco', 'Director de Intranet Adelante', array['+34 600 051 224'], array['rosario.nieves.carrasco57@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('d488f348-2abc-4359-be7e-b7001faddd31', 'Benito Abreu Alba', 'Supervisor de Mercados Cliente', array['+34 600 076 778'], array['benito.abreu.alba44@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('75e732a8-dbdd-4e90-ae70-536ed605aaf5', 'Consejería de Papelería', 'regional_government', 'Zaragoza', '9db52bec-0a21-44b8-b5e7-bef62f66d632', array['+34 600 063 150'],
  array['info.5@example.org'], 'https://org5.example.org', 'Ronda Salvador 34');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('75e732a8-dbdd-4e90-ae70-536ed605aaf5', 'Ramiro Montéz Castellanos', 'Coordinador de Calidad Futuro', array['+34 600 008 354'], array['ramiro.montez.castellanos2@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('3a1b118d-58ac-41f4-8ac7-316ae28f3ee0', 'Ayuntamiento de San Cristróbal de la Laguna', 'city_council', 'San Cristróbal de la Laguna', '9db52bec-0a21-44b8-b5e7-bef62f66d632', array['+34 600 023 379'],
  array['info.6@example.org'], 'https://org6.example.org', 'Quinta María Soledad 61');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('3a1b118d-58ac-41f4-8ac7-316ae28f3ee0', 'Ana Delao Vargas', 'Supervisor de Aplicaciones Humano', array['+34 600 087 123'], array['ana.delao.vargas1@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('bcb7a521-8796-4173-b7ad-37a8554b0df1', 'Servicios Sociales Pozuelo de Alarcón', 'social_services', 'Pozuelo de Alarcón', '9db52bec-0a21-44b8-b5e7-bef62f66d632', array['+34 600 079 765'],
  array['info.7@example.org'], 'https://org7.example.org', 'Salida Miguel Ángel Ulibarri Juárez, 65');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('bcb7a521-8796-4173-b7ad-37a8554b0df1', 'Daniel Lomeli Apodaca', 'Asociado de Web Directo', array['+34 600 043 753'], array['daniel.lomeli.apodaca7@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('4ac55f8a-cb1e-4bf1-92d6-c8856c978ee4', 'Asociación Red de Apoyo de Almería', 'association', 'Almería', '3346f9f7-927b-44fd-8890-c00d2ae891c8', array['+34 600 015 846'],
  array['info.8@example.org'], 'https://org8.example.org', 'Avenida Caridad Trujillo Rascón 87');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('4ac55f8a-cb1e-4bf1-92d6-c8856c978ee4', 'Berta Madrid Covarrubias', 'Especialista de Contabilidad Producto', array['+34 600 089 857'], array['berta.madrid.covarrubias50@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('4ac55f8a-cb1e-4bf1-92d6-c8856c978ee4', 'Cristián Guerra Delvalle', 'Ejecutivo de Soluciones International', array['+34 600 028 963'], array['cristian.guerra.delvalle9@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('8c8df1ce-a2aa-453f-8714-9888dec291eb', 'Alcántar Vallejo Gaitán Orta Hermanos', 'partner_company', 'Alcoy', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', array['+34 600 046 158'],
  array['info.9@example.org'], 'https://org9.example.org', 'Ronda Miguel Ángel s/n.');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('8c8df1ce-a2aa-453f-8714-9888dec291eb', 'Norma Delvalle Montaño', 'Desarrollador de Aplicaciones Central', array['+34 600 035 632'], array['norma.delvalle.montano98@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('5e13183b-1fd2-4202-ba90-864ef236e106', 'Consejería de Moda', 'regional_government', 'Estepona', '9db52bec-0a21-44b8-b5e7-bef62f66d632', array['+34 600 010 411'],
  array['info.10@example.org'], 'https://org10.example.org', 'Ramal Diana s/n.');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('5e13183b-1fd2-4202-ba90-864ef236e106', 'María Elena Quezada Orosco', 'Analista de Interacciones Senior', array['+34 600 052 516'], array['maria.elena.quezada.orosco95@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('5e13183b-1fd2-4202-ba90-864ef236e106', 'Marta Laboy Cornejo', 'Planificador de Calidad Regional', array['+34 600 064 647'], array['marta.laboy.cornejo97@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('b02e0fcb-4c40-4e37-8f3a-4f8fdd180487', 'Ayuntamiento de Coslada', 'city_council', 'Coslada', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', array['+34 600 047 104'],
  array['info.11@example.org'], 'https://org11.example.org', 'Caserio Lucas, 7');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('b02e0fcb-4c40-4e37-8f3a-4f8fdd180487', 'Marco Antonio Leyva Colunga', 'Ejecutivo de Investigación Heredado', array['+34 600 004 480'], array['marco.antonio.leyva.colunga93@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('08ff3790-79ab-4819-abd8-6140ef70c941', 'Servicios Sociales Gandía', 'social_services', 'Gandía', '3346f9f7-927b-44fd-8890-c00d2ae891c8', array['+34 600 031 568'],
  array['info.12@example.org'], 'https://org12.example.org', 'Cuesta Martín, 4');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('08ff3790-79ab-4819-abd8-6140ef70c941', 'Gustavo Quiñónez Casanova', 'Productor de Implementación Adelante', array['+34 600 030 548'], array['gustavo.quinonez.casanova28@example.org']);
insert into public.referral_bodies (id, name, organization_id) values ('e91210a8-bf2c-443e-97d1-d0c4a92d12fb', '{"en":"Social services","es":"Servicios sociales","ca-valencia":"Serveis socials"}'::jsonb, '20cc3688-2410-4982-839e-f209556c065c');
insert into public.referral_bodies (id, name, organization_id) values ('22b3eb46-36c9-4428-9060-8ff432b2c263', '{"en":"Employment office","es":"Oficina de empleo","ca-valencia":"Oficina d''ocupació"}'::jsonb, '3e761c7a-70fd-4be0-9462-05f01680c4ec');
insert into public.referral_bodies (id, name, organization_id) values ('1b5836db-2618-4a10-8c66-dd2938fa8c7a', '{"en":"Education department","es":"Departamento de educación","ca-valencia":"Departament d''educació"}'::jsonb, '6ae3fccb-201a-4cef-880d-0c51acbb14b9');
insert into public.referral_bodies (id, name, organization_id) values ('23729148-9a0c-441b-b355-41e8e9dd04d8', '{"en":"Legal aid","es":"Asistencia jurídica","ca-valencia":"Assistència jurídica"}'::jsonb, 'd488f348-2abc-4359-be7e-b7001faddd31');

insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('c28f2bed-1570-440c-b520-89ac9fcc12d6', '2026-02-03', 'Carolina Rubio Apodaca Luna Ramírez', 'carolina.rubio.apodaca.luna.ramirez90@example.org', '+34 600 081 035', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('c28f2bed-1570-440c-b520-89ac9fcc12d6', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('3825b5ab-8fc0-476d-83f0-381764ff5533', '2026-02-22', 'Carolina', 'Rubio Apodaca Luna Ramírez', 'carolina.rubio.apodaca.luna.ramirez90@example.org', '+34 600 081 035', '48475',
  'Valdemoro', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'pending_payment',
  null, 'c28f2bed-1570-440c-b520-89ac9fcc12d6', '2026-02-22', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '3825b5ab-8fc0-476d-83f0-381764ff5533', status = 'converted' where id = 'c28f2bed-1570-440c-b520-89ac9fcc12d6';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('3825b5ab-8fc0-476d-83f0-381764ff5533', 'Conjunto Marta Piña Delgado, 26', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('3825b5ab-8fc0-476d-83f0-381764ff5533', 'child', 2008);
insert into public.family_members (member_id, relationship, birth_year) values ('3825b5ab-8fc0-476d-83f0-381764ff5533', 'child', 2018);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('9cc6b39f-4761-45d4-91d4-0b0c6a0489d0', '2026-03-14', 'Lilia Ríos Martínez Heredia Bernal', 'lilia.rios.martinez.heredia.bernal15@example.org', '+34 600 058 303', 'web',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('9cc6b39f-4761-45d4-91d4-0b0c6a0489d0', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('f98e9827-0a83-49b4-a1e5-69f0e756e4d3', '2026-03-25', 'Lilia', 'Ríos Martínez Heredia Bernal', 'lilia.rios.martinez.heredia.bernal15@example.org', '+34 600 058 303', '78255',
  'Chiclana de la Frontera', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'web', 'left',
  null, '9cc6b39f-4761-45d4-91d4-0b0c6a0489d0', '2026-03-25', true, now(), 'v1',
  false, '2026-11-29');
update public.contacts set member_id = 'f98e9827-0a83-49b4-a1e5-69f0e756e4d3', status = 'converted' where id = '9cc6b39f-4761-45d4-91d4-0b0c6a0489d0';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('f98e9827-0a83-49b4-a1e5-69f0e756e4d3', 'Terrenos Pablo, 4', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('f98e9827-0a83-49b4-a1e5-69f0e756e4d3', 'child', 2026);
insert into public.family_members (member_id, relationship, birth_year) values ('f98e9827-0a83-49b4-a1e5-69f0e756e4d3', 'child', 2014);
insert into public.family_members (member_id, relationship, birth_year) values ('f98e9827-0a83-49b4-a1e5-69f0e756e4d3', 'child', 2016);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('f72b0325-780b-4501-b583-521e21f66686', '2025-08-19', 'Estela Sepúlveda Gastélum Collado Jáquez', 'estela.sepulveda.gastelum.collado.jaquez4@example.org', '+34 600 044 092', 'web',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('f72b0325-780b-4501-b583-521e21f66686', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('8bd9eadc-7491-458f-9592-11542743f706', '2025-08-24', 'Estela', 'Sepúlveda Gastélum Collado Jáquez', 'estela.sepulveda.gastelum.collado.jaquez4@example.org', '+34 600 044 092', '25447',
  'Estepona', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'web', 'active',
  null, 'f72b0325-780b-4501-b583-521e21f66686', '2025-08-24', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '8bd9eadc-7491-458f-9592-11542743f706', status = 'converted' where id = 'f72b0325-780b-4501-b583-521e21f66686';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('8bd9eadc-7491-458f-9592-11542743f706', 'Edificio Patricio Ponce González, 6', false, 'none', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('8bd9eadc-7491-458f-9592-11542743f706', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6');
insert into public.family_members (member_id, relationship, birth_year) values ('8bd9eadc-7491-458f-9592-11542743f706', 'child', 2016);
insert into public.family_members (member_id, relationship, birth_year) values ('8bd9eadc-7491-458f-9592-11542743f706', 'child', 2014);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('8bd9eadc-7491-458f-9592-11542743f706', '2025-08-24', 25, 'bank_transfer', '2025-08-24', '2026-08-24');
insert into public.member_cards (member_id, issued_on, expires_on) values ('8bd9eadc-7491-458f-9592-11542743f706', '2025-08-24', '2026-08-24');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('9ea5ba74-3bbb-417b-9f9f-b696dd627ee0', '2025-08-17', 'Ana María Candelaria Molina Bustos Arce', 'ana.maria.candelaria.molina.bustos.arce51@example.org', '+34 600 041 687', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('9ea5ba74-3bbb-417b-9f9f-b696dd627ee0', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('348d38e1-b800-4083-9be4-d869810c0cc8', '2025-09-06', 'Ana María', 'Candelaria Molina Bustos Arce', 'ana.maria.candelaria.molina.bustos.arce51@example.org', '+34 600 041 687', '37846',
  'Granollers', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'whatsapp', 'issue',
  'Possible duplicate: missing ID document', '9ea5ba74-3bbb-417b-9f9f-b696dd627ee0', '2025-09-06', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '348d38e1-b800-4083-9be4-d869810c0cc8', status = 'converted' where id = '9ea5ba74-3bbb-417b-9f9f-b696dd627ee0';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('348d38e1-b800-4083-9be4-d869810c0cc8', 'Camino Antonia 7', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('348d38e1-b800-4083-9be4-d869810c0cc8', 'child', 2020);
insert into public.family_members (member_id, relationship, birth_year) values ('348d38e1-b800-4083-9be4-d869810c0cc8', 'child', 2026);
insert into public.family_members (member_id, relationship, birth_year) values ('348d38e1-b800-4083-9be4-d869810c0cc8', 'child', 2026);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('77e0cbb5-a93b-4cba-b87b-f4153b773f69', '2025-12-23', 'Catalina Alarcón Otero Amador Barraza', 'catalina.alarcon.otero.amador.barraza73@example.org', '+34 600 056 818', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('77e0cbb5-a93b-4cba-b87b-f4153b773f69', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('db8c3ccc-cfc0-4787-9151-98578a52708a', '2026-01-04', 'Catalina', 'Alarcón Otero Amador Barraza', 'catalina.alarcon.otero.amador.barraza73@example.org', '+34 600 056 818', '88679',
  'Orihuela', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'active',
  null, '77e0cbb5-a93b-4cba-b87b-f4153b773f69', '2026-01-04', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'db8c3ccc-cfc0-4787-9151-98578a52708a', status = 'converted' where id = '77e0cbb5-a93b-4cba-b87b-f4153b773f69';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('db8c3ccc-cfc0-4787-9151-98578a52708a', 'Camino Marta Ávalos Gil, 9', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('db8c3ccc-cfc0-4787-9151-98578a52708a', 'child', 2016);
insert into public.family_members (member_id, relationship, birth_year) values ('db8c3ccc-cfc0-4787-9151-98578a52708a', 'child', 2025);
insert into public.family_members (member_id, relationship, birth_year) values ('db8c3ccc-cfc0-4787-9151-98578a52708a', 'child', 2018);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('db8c3ccc-cfc0-4787-9151-98578a52708a', '2026-01-04', 25, 'bank_transfer', '2026-01-04', '2027-01-04');
insert into public.member_cards (member_id, issued_on, expires_on) values ('db8c3ccc-cfc0-4787-9151-98578a52708a', '2026-01-04', '2027-01-04');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('a3c200a0-0ec6-4592-84d3-7934bddc1c70', '2025-08-03', 'Gloria Roldán Salcido Tórrez Mireles', 'gloria.roldan.salcido.torrez.mireles87@example.org', '+34 600 023 381', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('a3c200a0-0ec6-4592-84d3-7934bddc1c70', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('36016dcd-0ac6-4c21-9664-dfc1e5f4f671', '2025-08-19', 'Gloria', 'Roldán Salcido Tórrez Mireles', 'gloria.roldan.salcido.torrez.mireles87@example.org', '+34 600 023 381', '06889',
  'Valdemoro', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'whatsapp', 'active',
  null, 'a3c200a0-0ec6-4592-84d3-7934bddc1c70', '2025-08-19', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '36016dcd-0ac6-4c21-9664-dfc1e5f4f671', status = 'converted' where id = 'a3c200a0-0ec6-4592-84d3-7934bddc1c70';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('36016dcd-0ac6-4c21-9664-dfc1e5f4f671', 'Solar Mariana Cruz Alvarado 6', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('36016dcd-0ac6-4c21-9664-dfc1e5f4f671', 'child', 2010);
insert into public.family_members (member_id, relationship, birth_year) values ('36016dcd-0ac6-4c21-9664-dfc1e5f4f671', 'child', 2019);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('36016dcd-0ac6-4c21-9664-dfc1e5f4f671', '2025-08-19', 25, 'bizum', '2025-08-19', '2026-08-19');
insert into public.member_cards (member_id, issued_on, expires_on) values ('36016dcd-0ac6-4c21-9664-dfc1e5f4f671', '2025-08-19', '2026-08-19');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('2acad939-5dfd-4eea-b781-3f1f84338e37', '2026-02-28', 'Teresa Lovato Laureano Murillo Galindo', 'teresa.lovato.laureano.murillo.galindo35@example.org', '+34 600 032 658', 'in_person',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('2acad939-5dfd-4eea-b781-3f1f84338e37', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('fa4d7032-7285-423c-8ade-06564f6d9057', '2026-03-19', 'Teresa', 'Lovato Laureano Murillo Galindo', 'teresa.lovato.laureano.murillo.galindo35@example.org', '+34 600 032 658', '57503',
  'Cerdañola del Vallés', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'in_person', 'issue',
  'Possible duplicate: missing ID document', '2acad939-5dfd-4eea-b781-3f1f84338e37', '2026-03-19', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'fa4d7032-7285-423c-8ade-06564f6d9057', status = 'converted' where id = '2acad939-5dfd-4eea-b781-3f1f84338e37';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('fa4d7032-7285-423c-8ade-06564f6d9057', 'Caserio Rodrigo 3', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('fa4d7032-7285-423c-8ade-06564f6d9057', 'child', 2023);
insert into public.family_members (member_id, relationship, birth_year) values ('fa4d7032-7285-423c-8ade-06564f6d9057', 'child', 2017);
insert into public.family_members (member_id, relationship, birth_year) values ('fa4d7032-7285-423c-8ade-06564f6d9057', 'child', 2018);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('dee59f73-9d8c-449f-9b6b-49ac33f34092', '2026-06-17', 'Reina Griego Valdés Palacios Tejeda', 'reina.griego.valdes.palacios.tejeda31@example.org', '+34 600 095 603', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('dee59f73-9d8c-449f-9b6b-49ac33f34092', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('ebad8a87-046c-405d-8a5f-1d89c6462017', '2026-07-01', 'Reina', 'Griego Valdés Palacios Tejeda', 'reina.griego.valdes.palacios.tejeda31@example.org', '+34 600 095 603', '52290',
  'Pamplona', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'whatsapp', 'left',
  null, 'dee59f73-9d8c-449f-9b6b-49ac33f34092', '2026-07-01', true, now(), 'v1',
  true, '2026-11-29');
update public.contacts set member_id = 'ebad8a87-046c-405d-8a5f-1d89c6462017', status = 'converted' where id = 'dee59f73-9d8c-449f-9b6b-49ac33f34092';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('ebad8a87-046c-405d-8a5f-1d89c6462017', 'Sector Patricio Ponce Curiel, 47', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('ebad8a87-046c-405d-8a5f-1d89c6462017', 'child', 2014);
insert into public.family_members (member_id, relationship, birth_year) values ('ebad8a87-046c-405d-8a5f-1d89c6462017', 'child', 2016);
insert into public.family_members (member_id, relationship, birth_year) values ('ebad8a87-046c-405d-8a5f-1d89c6462017', 'child', 2017);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('8cd7ebb5-aa96-42e8-a193-97982c6486dc', '2025-07-15', 'María Soledad Echevarría Menéndez Armendáriz Menchaca', 'maria.soledad.echevarria.menendez.armendariz.menchaca84@example.org', '+34 600 058 006', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('8cd7ebb5-aa96-42e8-a193-97982c6486dc', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('18e021ee-418b-43c1-ac99-fe0af6acc6b6', '2025-07-26', 'María Soledad', 'Echevarría Menéndez Armendáriz Menchaca', 'maria.soledad.echevarria.menendez.armendariz.menchaca84@example.org', '+34 600 058 006', '35893',
  'Manresa', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'email', 'active',
  null, '8cd7ebb5-aa96-42e8-a193-97982c6486dc', '2025-07-26', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '18e021ee-418b-43c1-ac99-fe0af6acc6b6', status = 'converted' where id = '8cd7ebb5-aa96-42e8-a193-97982c6486dc';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('18e021ee-418b-43c1-ac99-fe0af6acc6b6', 'Chalet Barbara 70', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('18e021ee-418b-43c1-ac99-fe0af6acc6b6', 'child', 2024);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('18e021ee-418b-43c1-ac99-fe0af6acc6b6', '2025-07-26', 25, 'bank_transfer', '2025-07-26', '2026-07-26');
insert into public.member_cards (member_id, issued_on, expires_on) values ('18e021ee-418b-43c1-ac99-fe0af6acc6b6', '2025-07-26', '2026-07-26');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('54c91525-c1d6-4cf5-a0ad-c84386841fda', '2025-12-01', 'Marilú Gurule Caballero Cepeda Arias', 'marilu.gurule.caballero.cepeda.arias60@example.org', '+34 600 091 223', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('54c91525-c1d6-4cf5-a0ad-c84386841fda', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('10ad0604-ea9a-48e9-9595-832ef211224b', '2025-12-15', 'Marilú', 'Gurule Caballero Cepeda Arias', 'marilu.gurule.caballero.cepeda.arias60@example.org', '+34 600 091 223', '03884',
  'Mérida', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'email', 'active',
  null, '54c91525-c1d6-4cf5-a0ad-c84386841fda', '2025-12-15', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '10ad0604-ea9a-48e9-9595-832ef211224b', status = 'converted' where id = '54c91525-c1d6-4cf5-a0ad-c84386841fda';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('10ad0604-ea9a-48e9-9595-832ef211224b', 'Plaza Irene Reynoso Arteaga, 59', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('10ad0604-ea9a-48e9-9595-832ef211224b', 'child', 2010);
insert into public.family_members (member_id, relationship, birth_year) values ('10ad0604-ea9a-48e9-9595-832ef211224b', 'child', 2023);
insert into public.family_members (member_id, relationship, birth_year) values ('10ad0604-ea9a-48e9-9595-832ef211224b', 'child', 2009);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('10ad0604-ea9a-48e9-9595-832ef211224b', '2025-12-15', 25, 'bank_transfer', '2025-12-15', '2026-12-15');
insert into public.member_cards (member_id, issued_on, expires_on) values ('10ad0604-ea9a-48e9-9595-832ef211224b', '2025-12-15', '2026-12-15');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('14c58233-8980-4f0e-9366-d16bb8ffa4ed', '2026-05-30', 'Clara Aguilera Cano Negrón Borrego', 'clara.aguilera.cano.negron.borrego71@example.org', '+34 600 024 154', 'in_person',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('14c58233-8980-4f0e-9366-d16bb8ffa4ed', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('ce27e676-cb58-4b01-9a29-ebfbb95ebeab', '2026-06-01', 'Clara', 'Aguilera Cano Negrón Borrego', 'clara.aguilera.cano.negron.borrego71@example.org', '+34 600 024 154', '07886',
  'Alicante', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'in_person', 'active',
  null, '14c58233-8980-4f0e-9366-d16bb8ffa4ed', '2026-06-01', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'ce27e676-cb58-4b01-9a29-ebfbb95ebeab', status = 'converted' where id = '14c58233-8980-4f0e-9366-d16bb8ffa4ed';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('ce27e676-cb58-4b01-9a29-ebfbb95ebeab', 'Avenida Marcela Urrutia Carbajal, 94', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('ce27e676-cb58-4b01-9a29-ebfbb95ebeab', 'child', 2009);
insert into public.family_members (member_id, relationship, birth_year) values ('ce27e676-cb58-4b01-9a29-ebfbb95ebeab', 'child', 2023);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('ce27e676-cb58-4b01-9a29-ebfbb95ebeab', '2026-06-01', 25, 'bizum', '2026-06-01', '2027-06-01');
insert into public.member_cards (member_id, issued_on, expires_on) values ('ce27e676-cb58-4b01-9a29-ebfbb95ebeab', '2026-06-01', '2027-06-01');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('09a70137-e429-4a59-b41f-d3a2e142ee6c', '2026-05-16', 'Mónica Matías Adame Canales Sanabria', 'monica.matias.adame.canales.sanabria71@example.org', '+34 600 019 773', 'web',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('09a70137-e429-4a59-b41f-d3a2e142ee6c', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('9597e041-1fa4-4c60-bf4d-09e232d354ca', '2026-05-22', 'Mónica', 'Matías Adame Canales Sanabria', 'monica.matias.adame.canales.sanabria71@example.org', '+34 600 019 773', '18909',
  'Córdoba', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'web', 'pending_payment',
  null, '09a70137-e429-4a59-b41f-d3a2e142ee6c', '2026-05-22', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '9597e041-1fa4-4c60-bf4d-09e232d354ca', status = 'converted' where id = '09a70137-e429-4a59-b41f-d3a2e142ee6c';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('9597e041-1fa4-4c60-bf4d-09e232d354ca', 'Camino Antonia s/n.', false, 'general', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('9597e041-1fa4-4c60-bf4d-09e232d354ca', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6');
insert into public.family_members (member_id, relationship, birth_year) values ('9597e041-1fa4-4c60-bf4d-09e232d354ca', 'child', 2011);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('ed54de77-435d-4e35-aeab-b539c04e5e09', '2025-12-04', 'María Elena Iglesias Marín Ponce Vanegas', 'maria.elena.iglesias.marin.ponce.vanegas77@example.org', '+34 600 002 800', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('ed54de77-435d-4e35-aeab-b539c04e5e09', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('3d7eeb60-d5fa-4f9a-88a0-cb8c5b5c370d', '2025-12-13', 'María Elena', 'Iglesias Marín Ponce Vanegas', 'maria.elena.iglesias.marin.ponce.vanegas77@example.org', '+34 600 002 800', '39975',
  'Santa Cruz de Tenerife', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'phone', 'active',
  null, 'ed54de77-435d-4e35-aeab-b539c04e5e09', '2025-12-13', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '3d7eeb60-d5fa-4f9a-88a0-cb8c5b5c370d', status = 'converted' where id = 'ed54de77-435d-4e35-aeab-b539c04e5e09';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('3d7eeb60-d5fa-4f9a-88a0-cb8c5b5c370d', 'Lado Mario Vargas Calderón s/n.', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('3d7eeb60-d5fa-4f9a-88a0-cb8c5b5c370d', 'child', 2018);
insert into public.family_members (member_id, relationship, birth_year) values ('3d7eeb60-d5fa-4f9a-88a0-cb8c5b5c370d', 'child', 2018);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('3d7eeb60-d5fa-4f9a-88a0-cb8c5b5c370d', '2025-12-13', 25, 'bank_transfer', '2025-12-13', '2026-12-13');
insert into public.member_cards (member_id, issued_on, expires_on) values ('3d7eeb60-d5fa-4f9a-88a0-cb8c5b5c370d', '2025-12-13', '2026-12-13');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('6627b41c-74e2-4068-bfa2-2888d2c3adff', '2026-11-28', 'Marta Lara Treviño Mata Roybal', 'marta.lara.trevino.mata.roybal94@example.org', '+34 600 051 165', 'in_person',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('6627b41c-74e2-4068-bfa2-2888d2c3adff', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('e914c213-a79a-4fbb-adb4-8c88bf8729e2', '2026-11-29', 'Marta', 'Lara Treviño Mata Roybal', 'marta.lara.trevino.mata.roybal94@example.org', '+34 600 051 165', '59216',
  'Aýna', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'in_person', 'active',
  null, '6627b41c-74e2-4068-bfa2-2888d2c3adff', '2026-11-29', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'e914c213-a79a-4fbb-adb4-8c88bf8729e2', status = 'converted' where id = '6627b41c-74e2-4068-bfa2-2888d2c3adff';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('e914c213-a79a-4fbb-adb4-8c88bf8729e2', 'Cuesta Verónica Preciado Crespo s/n.', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('e914c213-a79a-4fbb-adb4-8c88bf8729e2', 'child', 2011);
insert into public.family_members (member_id, relationship, birth_year) values ('e914c213-a79a-4fbb-adb4-8c88bf8729e2', 'child', 2015);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('e914c213-a79a-4fbb-adb4-8c88bf8729e2', '2026-11-29', 25, 'bank_transfer', '2026-11-29', '2027-11-29');
insert into public.member_cards (member_id, issued_on, expires_on) values ('e914c213-a79a-4fbb-adb4-8c88bf8729e2', '2026-11-29', '2027-11-29');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('8cd75c98-8943-4e49-99e8-e68b8a6eeca9', '2026-06-14', 'Gabriela Robles Laboy Ríos Trejo', 'gabriela.robles.laboy.rios.trejo91@example.org', '+34 600 020 369', 'web',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('8cd75c98-8943-4e49-99e8-e68b8a6eeca9', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('be736b3c-c5e9-4275-a68b-d7fa73cfc5f4', '2026-07-01', 'Gabriela', 'Robles Laboy Ríos Trejo', 'gabriela.robles.laboy.rios.trejo91@example.org', '+34 600 020 369', '55031',
  'Collado Villalba', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'web', 'exempt',
  null, '8cd75c98-8943-4e49-99e8-e68b8a6eeca9', '2026-07-01', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'be736b3c-c5e9-4275-a68b-d7fa73cfc5f4', status = 'converted' where id = '8cd75c98-8943-4e49-99e8-e68b8a6eeca9';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('be736b3c-c5e9-4275-a68b-d7fa73cfc5f4', 'Plaza Micaela Rosales Ávalos, 2', true, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('be736b3c-c5e9-4275-a68b-d7fa73cfc5f4', 'child', 2017);
insert into public.family_members (member_id, relationship, birth_year) values ('be736b3c-c5e9-4275-a68b-d7fa73cfc5f4', 'child', 2008);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('069f0e88-df96-4c8c-931d-dda4eafe1eb2', '2025-07-05', 'Alicia Zamora Casarez Godoy Delao', 'alicia.zamora.casarez.godoy.delao13@example.org', '+34 600 032 233', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('069f0e88-df96-4c8c-931d-dda4eafe1eb2', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('21c481e6-b3aa-4937-87cf-8ea1e69938b9', '2025-07-13', 'Alicia', 'Zamora Casarez Godoy Delao', 'alicia.zamora.casarez.godoy.delao13@example.org', '+34 600 032 233', '05439',
  'Molina de Segura', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'whatsapp', 'pending_payment',
  null, '069f0e88-df96-4c8c-931d-dda4eafe1eb2', '2025-07-13', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '21c481e6-b3aa-4937-87cf-8ea1e69938b9', status = 'converted' where id = '069f0e88-df96-4c8c-931d-dda4eafe1eb2';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('21c481e6-b3aa-4937-87cf-8ea1e69938b9', 'Lado Cristina Esparza Lemus s/n.', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('21c481e6-b3aa-4937-87cf-8ea1e69938b9', 'child', 2017);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('e9777405-9360-4c4a-8cf3-643071ee40fa', '2025-08-12', 'Caridad Jaimes Becerra Carrillo Valdez', 'caridad.jaimes.becerra.carrillo.valdez16@example.org', '+34 600 011 393', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('e9777405-9360-4c4a-8cf3-643071ee40fa', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('ebd3a4be-9d28-4102-bbcf-0b052172f72e', '2025-09-01', 'Caridad', 'Jaimes Becerra Carrillo Valdez', 'caridad.jaimes.becerra.carrillo.valdez16@example.org', '+34 600 011 393', '57068',
  'Algeciras', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'whatsapp', 'active',
  null, 'e9777405-9360-4c4a-8cf3-643071ee40fa', '2025-09-01', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'ebd3a4be-9d28-4102-bbcf-0b052172f72e', status = 'converted' where id = 'e9777405-9360-4c4a-8cf3-643071ee40fa';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('ebd3a4be-9d28-4102-bbcf-0b052172f72e', 'Avenida Mercedes Anaya Godínez s/n.', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('ebd3a4be-9d28-4102-bbcf-0b052172f72e', 'child', 2025);
insert into public.family_members (member_id, relationship, birth_year) values ('ebd3a4be-9d28-4102-bbcf-0b052172f72e', 'child', 2016);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('ebd3a4be-9d28-4102-bbcf-0b052172f72e', '2025-09-01', 25, 'bizum', '2025-09-01', '2026-09-01');
insert into public.member_cards (member_id, issued_on, expires_on) values ('ebd3a4be-9d28-4102-bbcf-0b052172f72e', '2025-09-01', '2026-09-01');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('ca861694-50bf-41ac-98aa-caed36bfa24c', '2025-05-08', 'Gabriela Zelaya Estrada Pedraza Barraza', 'gabriela.zelaya.estrada.pedraza.barraza53@example.org', '+34 600 052 846', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('ca861694-50bf-41ac-98aa-caed36bfa24c', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('476bc2a8-f759-43f3-8888-231df90338ab', '2025-05-23', 'Gabriela', 'Zelaya Estrada Pedraza Barraza', 'gabriela.zelaya.estrada.pedraza.barraza53@example.org', '+34 600 052 846', '53015',
  'Albacete', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'email', 'active',
  null, 'ca861694-50bf-41ac-98aa-caed36bfa24c', '2025-05-23', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '476bc2a8-f759-43f3-8888-231df90338ab', status = 'converted' where id = 'ca861694-50bf-41ac-98aa-caed36bfa24c';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('476bc2a8-f759-43f3-8888-231df90338ab', 'Edificio Magdalena Arellano Tijerina s/n.', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('476bc2a8-f759-43f3-8888-231df90338ab', 'child', 2019);
insert into public.family_members (member_id, relationship, birth_year) values ('476bc2a8-f759-43f3-8888-231df90338ab', 'child', 2025);
insert into public.family_members (member_id, relationship, birth_year) values ('476bc2a8-f759-43f3-8888-231df90338ab', 'child', 2024);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('476bc2a8-f759-43f3-8888-231df90338ab', '2025-05-23', 25, 'bank_transfer', '2025-05-23', '2026-05-23');
insert into public.member_cards (member_id, issued_on, expires_on) values ('476bc2a8-f759-43f3-8888-231df90338ab', '2025-05-23', '2026-05-23');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('127e9990-b421-453b-9a3b-744c90002779', '2025-04-28', 'Rosalia Robles Muro Ocasio Urrutia', 'rosalia.robles.muro.ocasio.urrutia82@example.org', '+34 600 079 180', 'web',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('127e9990-b421-453b-9a3b-744c90002779', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('b9dfef2b-0aa2-4f8a-8704-070ac1382ccb', '2025-05-02', 'Rosalia', 'Robles Muro Ocasio Urrutia', 'rosalia.robles.muro.ocasio.urrutia82@example.org', '+34 600 079 180', '32308',
  'Mataró', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'web', 'issue',
  'Possible duplicate: missing ID document', '127e9990-b421-453b-9a3b-744c90002779', '2025-05-02', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'b9dfef2b-0aa2-4f8a-8704-070ac1382ccb', status = 'converted' where id = '127e9990-b421-453b-9a3b-744c90002779';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('b9dfef2b-0aa2-4f8a-8704-070ac1382ccb', 'Colonia Juan Carlos 91', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('b9dfef2b-0aa2-4f8a-8704-070ac1382ccb', 'child', 2022);
insert into public.family_members (member_id, relationship, birth_year) values ('b9dfef2b-0aa2-4f8a-8704-070ac1382ccb', 'child', 2018);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('85001aaa-b540-49c7-a5af-0347d036991a', '2025-03-08', 'Carlota Vanegas Treviño Zayas Toro', 'carlota.vanegas.trevino.zayas.toro91@example.org', '+34 600 077 088', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('85001aaa-b540-49c7-a5af-0347d036991a', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('f52132a1-7b60-46db-93ef-f3b3efe14275', '2025-03-12', 'Carlota', 'Vanegas Treviño Zayas Toro', 'carlota.vanegas.trevino.zayas.toro91@example.org', '+34 600 077 088', '59970',
  'Marbella', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'phone', 'pending_payment',
  null, '85001aaa-b540-49c7-a5af-0347d036991a', '2025-03-12', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'f52132a1-7b60-46db-93ef-f3b3efe14275', status = 'converted' where id = '85001aaa-b540-49c7-a5af-0347d036991a';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('f52132a1-7b60-46db-93ef-f3b3efe14275', 'Puente Ricardo, 56', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('f52132a1-7b60-46db-93ef-f3b3efe14275', 'child', 2009);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('a8add449-8792-41b0-b5d7-6334a042348f', '2026-08-10', 'Adela Santillán Adame Zarate Calderón', 'adela.santillan.adame.zarate.calderon2@example.org', '+34 600 032 492', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('a8add449-8792-41b0-b5d7-6334a042348f', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('f4c5539b-4a95-419b-9291-dfe0a270c62a', '2026-08-24', 'Adela', 'Santillán Adame Zarate Calderón', 'adela.santillan.adame.zarate.calderon2@example.org', '+34 600 032 492', '39080',
  'Collado Villalba', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'email', 'left',
  null, 'a8add449-8792-41b0-b5d7-6334a042348f', '2026-08-24', true, now(), 'v1',
  true, '2026-11-29');
update public.contacts set member_id = 'f4c5539b-4a95-419b-9291-dfe0a270c62a', status = 'converted' where id = 'a8add449-8792-41b0-b5d7-6334a042348f';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('f4c5539b-4a95-419b-9291-dfe0a270c62a', 'Rua Lucas, 91', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('f4c5539b-4a95-419b-9291-dfe0a270c62a', 'child', 2013);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('561c9db0-984d-4782-b7f4-bfde0b0dcbec', '2026-05-10', 'Francisca Valenzuela Villagómez Valdez Tapia', 'francisca.valenzuela.villagomez.valdez.tapia64@example.org', '+34 600 040 954', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('561c9db0-984d-4782-b7f4-bfde0b0dcbec', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('67654e4b-9011-4d6f-892e-246c59c75998', '2026-05-16', 'Francisca', 'Valenzuela Villagómez Valdez Tapia', 'francisca.valenzuela.villagomez.valdez.tapia64@example.org', '+34 600 040 954', '04522',
  'Lorca', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'active',
  null, '561c9db0-984d-4782-b7f4-bfde0b0dcbec', '2026-05-16', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '67654e4b-9011-4d6f-892e-246c59c75998', status = 'converted' where id = '561c9db0-984d-4782-b7f4-bfde0b0dcbec';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('67654e4b-9011-4d6f-892e-246c59c75998', 'Gran Subida Eduardo, 2', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('67654e4b-9011-4d6f-892e-246c59c75998', 'child', 2020);
insert into public.family_members (member_id, relationship, birth_year) values ('67654e4b-9011-4d6f-892e-246c59c75998', 'child', 2010);
insert into public.family_members (member_id, relationship, birth_year) values ('67654e4b-9011-4d6f-892e-246c59c75998', 'child', 2012);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('67654e4b-9011-4d6f-892e-246c59c75998', '2026-05-16', 25, 'bank_transfer', '2026-05-16', '2027-05-16');
insert into public.member_cards (member_id, issued_on, expires_on) values ('67654e4b-9011-4d6f-892e-246c59c75998', '2026-05-16', '2027-05-16');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('80e24ed7-fe70-457a-9fb6-fee9ca49a7e5', '2026-01-01', 'Maricarmen Cotto Alfaro Arredondo Arteaga', 'maricarmen.cotto.alfaro.arredondo.arteaga43@example.org', '+34 600 092 054', 'web',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('80e24ed7-fe70-457a-9fb6-fee9ca49a7e5', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('7cd1f9bf-26c2-43f1-9994-f3385ac17c3c', '2026-01-04', 'Maricarmen', 'Cotto Alfaro Arredondo Arteaga', 'maricarmen.cotto.alfaro.arredondo.arteaga43@example.org', '+34 600 092 054', '69125',
  'Badalona', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'web', 'pending_payment',
  null, '80e24ed7-fe70-457a-9fb6-fee9ca49a7e5', '2026-01-04', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '7cd1f9bf-26c2-43f1-9994-f3385ac17c3c', status = 'converted' where id = '80e24ed7-fe70-457a-9fb6-fee9ca49a7e5';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('7cd1f9bf-26c2-43f1-9994-f3385ac17c3c', 'Rampa Alicia 53', false, 'none', true);
insert into public.family_members (member_id, relationship, birth_year) values ('7cd1f9bf-26c2-43f1-9994-f3385ac17c3c', 'child', 2018);
insert into public.family_members (member_id, relationship, birth_year) values ('7cd1f9bf-26c2-43f1-9994-f3385ac17c3c', 'child', 2023);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('3e1b3bd4-c5a4-480e-82ab-7ceb596f5307', '2025-06-30', 'Irene Galarza Echevarría Lara Chapa', 'irene.galarza.echevarria.lara.chapa61@example.org', '+34 600 035 621', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('3e1b3bd4-c5a4-480e-82ab-7ceb596f5307', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('2c1269fd-bc84-4e66-a6ae-b8dac16f1118', '2025-07-14', 'Irene', 'Galarza Echevarría Lara Chapa', 'irene.galarza.echevarria.lara.chapa61@example.org', '+34 600 035 621', '89065',
  'Telde', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'phone', 'issue',
  'Possible duplicate: missing ID document', '3e1b3bd4-c5a4-480e-82ab-7ceb596f5307', '2025-07-14', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '2c1269fd-bc84-4e66-a6ae-b8dac16f1118', status = 'converted' where id = '3e1b3bd4-c5a4-480e-82ab-7ceb596f5307';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('2c1269fd-bc84-4e66-a6ae-b8dac16f1118', 'Paseo Iván, 1', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('2c1269fd-bc84-4e66-a6ae-b8dac16f1118', 'child', 2024);
insert into public.family_members (member_id, relationship, birth_year) values ('2c1269fd-bc84-4e66-a6ae-b8dac16f1118', 'child', 2010);
insert into public.family_members (member_id, relationship, birth_year) values ('2c1269fd-bc84-4e66-a6ae-b8dac16f1118', 'child', 2025);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('5378c6a5-024e-4ae8-b80a-7ce8abf283b6', '2025-06-09', 'Concepción Longoria Almanza Tirado Olivera', 'concepcion.longoria.almanza.tirado.olivera14@example.org', '+34 600 018 012', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('5378c6a5-024e-4ae8-b80a-7ce8abf283b6', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', '2025-06-29', 'Concepción', 'Longoria Almanza Tirado Olivera', 'concepcion.longoria.almanza.tirado.olivera14@example.org', '+34 600 018 012', '25878',
  'Ceuta', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'email', 'issue',
  'Possible duplicate: missing ID document', '5378c6a5-024e-4ae8-b80a-7ce8abf283b6', '2025-06-29', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', status = 'converted' where id = '5378c6a5-024e-4ae8-b80a-7ce8abf283b6';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', 'Travesía Juana 13', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', 'child', 2012);
insert into public.family_members (member_id, relationship, birth_year) values ('15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', 'child', 2025);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('06945f76-bc88-437c-9306-e98cfaf3ad0d', '2025-05-29', 'Marta Carvajal Apodaca Jaimes Mayorga', 'marta.carvajal.apodaca.jaimes.mayorga36@example.org', '+34 600 073 979', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('06945f76-bc88-437c-9306-e98cfaf3ad0d', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', '2025-06-05', 'Marta', 'Carvajal Apodaca Jaimes Mayorga', 'marta.carvajal.apodaca.jaimes.mayorga36@example.org', '+34 600 073 979', '93987',
  'Majadahonda', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'whatsapp', 'left',
  null, '06945f76-bc88-437c-9306-e98cfaf3ad0d', '2025-06-05', true, now(), 'v1',
  false, '2026-11-29');
update public.contacts set member_id = '78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', status = 'converted' where id = '06945f76-bc88-437c-9306-e98cfaf3ad0d';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', 'Gran Subida Ana Luisa 99', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', 'child', 2018);
insert into public.family_members (member_id, relationship, birth_year) values ('78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', 'child', 2008);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('00bef56a-1fa7-452e-85d1-4d8b17f3fc22', '2025-07-05', 'Marilú Argüello Montañez Deleón Ortiz', 'marilu.arguello.montanez.deleon.ortiz76@example.org', '+34 600 088 497', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('00bef56a-1fa7-452e-85d1-4d8b17f3fc22', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('8285f3ce-26d9-4378-9557-c1b285eee4f7', '2025-07-06', 'Marilú', 'Argüello Montañez Deleón Ortiz', 'marilu.arguello.montanez.deleon.ortiz76@example.org', '+34 600 088 497', '88331',
  'Linares', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'whatsapp', 'exempt',
  null, '00bef56a-1fa7-452e-85d1-4d8b17f3fc22', '2025-07-06', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '8285f3ce-26d9-4378-9557-c1b285eee4f7', status = 'converted' where id = '00bef56a-1fa7-452e-85d1-4d8b17f3fc22';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('8285f3ce-26d9-4378-9557-c1b285eee4f7', 'Plaza Enrique Rubio Sepúlveda, 93', true, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('8285f3ce-26d9-4378-9557-c1b285eee4f7', 'child', 2021);
insert into public.family_members (member_id, relationship, birth_year) values ('8285f3ce-26d9-4378-9557-c1b285eee4f7', 'child', 2010);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('ad14946a-ef0a-4a6c-9769-41ccefceca53', '2026-06-30', 'Silvia Girón Feliciano Muro Navarrete', 'silvia.giron.feliciano.muro.navarrete97@example.org', '+34 600 000 683', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('ad14946a-ef0a-4a6c-9769-41ccefceca53', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('ff35e994-4f44-4eb8-b72f-742fb462a673', '2026-07-20', 'Silvia', 'Girón Feliciano Muro Navarrete', 'silvia.giron.feliciano.muro.navarrete97@example.org', '+34 600 000 683', '36547',
  'Chiclana de la Frontera', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'whatsapp', 'active',
  null, 'ad14946a-ef0a-4a6c-9769-41ccefceca53', '2026-07-20', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'ff35e994-4f44-4eb8-b72f-742fb462a673', status = 'converted' where id = 'ad14946a-ef0a-4a6c-9769-41ccefceca53';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('ff35e994-4f44-4eb8-b72f-742fb462a673', 'Subida Gerardo Cortés Moreno 39', false, 'in_progress', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('ff35e994-4f44-4eb8-b72f-742fb462a673', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6');
insert into public.family_members (member_id, relationship, birth_year) values ('ff35e994-4f44-4eb8-b72f-742fb462a673', 'child', 2013);
insert into public.family_members (member_id, relationship, birth_year) values ('ff35e994-4f44-4eb8-b72f-742fb462a673', 'child', 2016);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('ff35e994-4f44-4eb8-b72f-742fb462a673', '2026-07-20', 25, 'bank_transfer', '2026-07-20', '2027-07-20');
insert into public.member_cards (member_id, issued_on, expires_on) values ('ff35e994-4f44-4eb8-b72f-742fb462a673', '2026-07-20', '2027-07-20');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('48029a17-a946-4e92-bf10-4c7202175417', '2026-02-19', 'Emilia Monroy Guevara Soto Barreto', 'emilia.monroy.guevara.soto.barreto26@example.org', '+34 600 044 903', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('48029a17-a946-4e92-bf10-4c7202175417', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('68c23101-0b2a-4e68-a2b9-81774fad7a89', '2026-03-09', 'Emilia', 'Monroy Guevara Soto Barreto', 'emilia.monroy.guevara.soto.barreto26@example.org', '+34 600 044 903', '12951',
  'Viladecans', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'whatsapp', 'active',
  null, '48029a17-a946-4e92-bf10-4c7202175417', '2026-03-09', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '68c23101-0b2a-4e68-a2b9-81774fad7a89', status = 'converted' where id = '48029a17-a946-4e92-bf10-4c7202175417';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('68c23101-0b2a-4e68-a2b9-81774fad7a89', 'Lado Ramiro s/n.', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('68c23101-0b2a-4e68-a2b9-81774fad7a89', 'child', 2023);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('68c23101-0b2a-4e68-a2b9-81774fad7a89', '2026-03-09', 25, 'bank_transfer', '2026-03-09', '2027-03-09');
insert into public.member_cards (member_id, issued_on, expires_on) values ('68c23101-0b2a-4e68-a2b9-81774fad7a89', '2026-03-09', '2027-03-09');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('20d4d895-7b17-4904-9b70-b5c5cf9b3aab', '2026-05-16', 'Gabriela Aragón Báez Armenta Orozco', 'gabriela.aragon.baez.armenta.orozco41@example.org', '+34 600 018 120', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('20d4d895-7b17-4904-9b70-b5c5cf9b3aab', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('5925b530-8fe6-4cf2-9022-970bddaeb3f1', '2026-05-19', 'Gabriela', 'Aragón Báez Armenta Orozco', 'gabriela.aragon.baez.armenta.orozco41@example.org', '+34 600 018 120', '51371',
  'Santander', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'whatsapp', 'active',
  null, '20d4d895-7b17-4904-9b70-b5c5cf9b3aab', '2026-05-19', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '5925b530-8fe6-4cf2-9022-970bddaeb3f1', status = 'converted' where id = '20d4d895-7b17-4904-9b70-b5c5cf9b3aab';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('5925b530-8fe6-4cf2-9022-970bddaeb3f1', 'Barrio Florencia Merino Briseño, 70', false, 'special', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('5925b530-8fe6-4cf2-9022-970bddaeb3f1', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6');
insert into public.family_members (member_id, relationship, birth_year) values ('5925b530-8fe6-4cf2-9022-970bddaeb3f1', 'child', 2010);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('5925b530-8fe6-4cf2-9022-970bddaeb3f1', '2026-05-19', 25, 'bank_transfer', '2026-05-19', '2027-05-19');
insert into public.member_cards (member_id, issued_on, expires_on) values ('5925b530-8fe6-4cf2-9022-970bddaeb3f1', '2026-05-19', '2027-05-19');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('c4d853cc-c8d2-4fea-a75d-9ad9fc5840e5', '2025-03-04', 'Inés Guerra Sierra Santacruz Alonso', 'ines.guerra.sierra.santacruz.alonso40@example.org', '+34 600 047 518', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('c4d853cc-c8d2-4fea-a75d-9ad9fc5840e5', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('d9080219-14ce-4615-bbc2-24b1dba1ab8c', '2025-03-21', 'Inés', 'Guerra Sierra Santacruz Alonso', 'ines.guerra.sierra.santacruz.alonso40@example.org', '+34 600 047 518', '94606',
  'Gijón', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'email', 'left',
  null, 'c4d853cc-c8d2-4fea-a75d-9ad9fc5840e5', '2025-03-21', true, now(), 'v1',
  true, '2026-11-29');
update public.contacts set member_id = 'd9080219-14ce-4615-bbc2-24b1dba1ab8c', status = 'converted' where id = 'c4d853cc-c8d2-4fea-a75d-9ad9fc5840e5';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('d9080219-14ce-4615-bbc2-24b1dba1ab8c', 'Puente Laura Candelaria Armijo 9', false, 'in_progress', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('d9080219-14ce-4615-bbc2-24b1dba1ab8c', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6');
insert into public.family_members (member_id, relationship, birth_year) values ('d9080219-14ce-4615-bbc2-24b1dba1ab8c', 'child', 2012);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('82746024-6e1d-4227-8f81-7d4e3c8a88f3', '2025-01-23', 'Maica de Anda Argüello Cordero Heredia', 'maica.de.anda.arguello.cordero.heredia6@example.org', '+34 600 014 938', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('82746024-6e1d-4227-8f81-7d4e3c8a88f3', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('83b4afda-5a99-4b72-8d50-40992d29395b', '2025-02-04', 'Maica', 'de Anda Argüello Cordero Heredia', 'maica.de.anda.arguello.cordero.heredia6@example.org', '+34 600 014 938', '16602',
  'Paterna', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'whatsapp', 'pending_payment',
  null, '82746024-6e1d-4227-8f81-7d4e3c8a88f3', '2025-02-04', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '83b4afda-5a99-4b72-8d50-40992d29395b', status = 'converted' where id = '82746024-6e1d-4227-8f81-7d4e3c8a88f3';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('83b4afda-5a99-4b72-8d50-40992d29395b', 'Lado Gonzalo Treviño Chávez 6', false, 'special', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('83b4afda-5a99-4b72-8d50-40992d29395b', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6');
insert into public.family_members (member_id, relationship, birth_year) values ('83b4afda-5a99-4b72-8d50-40992d29395b', 'child', 2021);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('d8e556aa-f6e4-4e86-a53a-83c5505a5952', '2025-08-12', 'Marta Irizarry Terrazas Delao Ballesteros', 'marta.irizarry.terrazas.delao.ballesteros34@example.org', '+34 600 069 227', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('d8e556aa-f6e4-4e86-a53a-83c5505a5952', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('e92860cf-ff0c-4b4e-8ce3-73d063e577d5', '2025-08-15', 'Marta', 'Irizarry Terrazas Delao Ballesteros', 'marta.irizarry.terrazas.delao.ballesteros34@example.org', '+34 600 069 227', '04546',
  'Mérida', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'phone', 'active',
  null, 'd8e556aa-f6e4-4e86-a53a-83c5505a5952', '2025-08-15', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'e92860cf-ff0c-4b4e-8ce3-73d063e577d5', status = 'converted' where id = 'd8e556aa-f6e4-4e86-a53a-83c5505a5952';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('e92860cf-ff0c-4b4e-8ce3-73d063e577d5', 'Lado María del Carmen s/n.', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('e92860cf-ff0c-4b4e-8ce3-73d063e577d5', 'child', 2017);
insert into public.family_members (member_id, relationship, birth_year) values ('e92860cf-ff0c-4b4e-8ce3-73d063e577d5', 'child', 2021);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('e92860cf-ff0c-4b4e-8ce3-73d063e577d5', '2025-08-15', 25, 'bank_transfer', '2025-08-15', '2026-08-15');
insert into public.member_cards (member_id, issued_on, expires_on) values ('e92860cf-ff0c-4b4e-8ce3-73d063e577d5', '2025-08-15', '2026-08-15');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('85b73247-37af-4618-aafa-35eaa697d643', '2026-09-20', 'Emilia Carrasco Loya Magaña Córdova', 'emilia.carrasco.loya.magana.cordova87@example.org', '+34 600 060 070', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('85b73247-37af-4618-aafa-35eaa697d643', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('c32d63db-e696-4b25-aa4f-9d14ff1553ee', '2026-10-01', 'Emilia', 'Carrasco Loya Magaña Córdova', 'emilia.carrasco.loya.magana.cordova87@example.org', '+34 600 060 070', '06121',
  'Jaén', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'phone', 'active',
  null, '85b73247-37af-4618-aafa-35eaa697d643', '2026-10-01', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'c32d63db-e696-4b25-aa4f-9d14ff1553ee', status = 'converted' where id = '85b73247-37af-4618-aafa-35eaa697d643';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('c32d63db-e696-4b25-aa4f-9d14ff1553ee', 'Vía Elisa 5', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('c32d63db-e696-4b25-aa4f-9d14ff1553ee', 'child', 2010);
insert into public.family_members (member_id, relationship, birth_year) values ('c32d63db-e696-4b25-aa4f-9d14ff1553ee', 'child', 2013);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('c32d63db-e696-4b25-aa4f-9d14ff1553ee', '2026-10-01', 25, 'bank_transfer', '2026-10-01', '2027-10-01');
insert into public.member_cards (member_id, issued_on, expires_on) values ('c32d63db-e696-4b25-aa4f-9d14ff1553ee', '2026-10-01', '2027-10-01');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('8c17253d-15f3-45b8-986e-b8ce71be8d0c', '2026-01-05', 'Matilde Echevarría Vergara Zapata Ordóñez', 'matilde.echevarria.vergara.zapata.ordonez87@example.org', '+34 600 041 099', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('8c17253d-15f3-45b8-986e-b8ce71be8d0c', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('9928ffb6-6a44-4ed3-a4c9-d6f395ecf73e', '2026-01-11', 'Matilde', 'Echevarría Vergara Zapata Ordóñez', 'matilde.echevarria.vergara.zapata.ordonez87@example.org', '+34 600 041 099', '52452',
  'Orense', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'email', 'exempt',
  null, '8c17253d-15f3-45b8-986e-b8ce71be8d0c', '2026-01-11', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '9928ffb6-6a44-4ed3-a4c9-d6f395ecf73e', status = 'converted' where id = '8c17253d-15f3-45b8-986e-b8ce71be8d0c';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('9928ffb6-6a44-4ed3-a4c9-d6f395ecf73e', 'Paseo Martín Rocha Becerra 13', true, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('9928ffb6-6a44-4ed3-a4c9-d6f395ecf73e', 'child', 2014);
insert into public.family_members (member_id, relationship, birth_year) values ('9928ffb6-6a44-4ed3-a4c9-d6f395ecf73e', 'child', 2009);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('40528dcc-d31d-4035-885a-f2ab3ac2a5c0', '2025-11-13', 'Concepción Adorno Fernández Apodaca Alejandro', 'concepcion.adorno.fernandez.apodaca.alejandro12@example.org', '+34 600 025 908', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('40528dcc-d31d-4035-885a-f2ab3ac2a5c0', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('7ef3d61f-6519-4a84-b14e-6512089862e8', '2025-11-22', 'Concepción', 'Adorno Fernández Apodaca Alejandro', 'concepcion.adorno.fernandez.apodaca.alejandro12@example.org', '+34 600 025 908', '39973',
  'El Prat de LLobregat', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'whatsapp', 'pending_payment',
  null, '40528dcc-d31d-4035-885a-f2ab3ac2a5c0', '2025-11-22', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '7ef3d61f-6519-4a84-b14e-6512089862e8', status = 'converted' where id = '40528dcc-d31d-4035-885a-f2ab3ac2a5c0';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('7ef3d61f-6519-4a84-b14e-6512089862e8', 'Manzana Antonia, 7', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('7ef3d61f-6519-4a84-b14e-6512089862e8', 'child', 2019);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', '2026-11-12', 'Graciela Viera Muñiz Casillas Carrillo', 'graciela.viera.muniz.casillas.carrillo20@example.org', '+34 600 056 508', 'in_person',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('211cd728-7f44-497f-b326-04653af24bee', '2026-11-28', 'Graciela', 'Viera Muñiz Casillas Carrillo', 'graciela.viera.muniz.casillas.carrillo20@example.org', '+34 600 056 508', '16428',
  'Vigo', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'in_person', 'active',
  null, 'e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', '2026-11-28', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '211cd728-7f44-497f-b326-04653af24bee', status = 'converted' where id = 'e235bb6f-b6d2-4cb9-a406-4fc109a0aab7';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('211cd728-7f44-497f-b326-04653af24bee', 'Quinta Jordi Soto Véliz 92', false, 'in_progress', true);
insert into public.family_members (member_id, relationship, birth_year) values ('211cd728-7f44-497f-b326-04653af24bee', 'child', 2013);
insert into public.family_members (member_id, relationship, birth_year) values ('211cd728-7f44-497f-b326-04653af24bee', 'child', 2023);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('211cd728-7f44-497f-b326-04653af24bee', '2026-11-28', 25, 'bizum', '2026-11-28', '2027-11-28');
insert into public.member_cards (member_id, issued_on, expires_on) values ('211cd728-7f44-497f-b326-04653af24bee', '2026-11-28', '2027-11-28');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('a39aad92-119a-4d6f-9261-d79d6ca0719c', '2026-01-05', 'Marilú Ruelas Orellana Mesa Bernal', 'marilu.ruelas.orellana.mesa.bernal7@example.org', '+34 600 014 018', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('a39aad92-119a-4d6f-9261-d79d6ca0719c', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('cfe1d546-4472-4085-868f-d6bfa935c39c', '2026-01-11', 'Marilú', 'Ruelas Orellana Mesa Bernal', 'marilu.ruelas.orellana.mesa.bernal7@example.org', '+34 600 014 018', '66116',
  'Rivas-Vaciamadrid', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'email', 'active',
  null, 'a39aad92-119a-4d6f-9261-d79d6ca0719c', '2026-01-11', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'cfe1d546-4472-4085-868f-d6bfa935c39c', status = 'converted' where id = 'a39aad92-119a-4d6f-9261-d79d6ca0719c';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('cfe1d546-4472-4085-868f-d6bfa935c39c', 'Extramuros José María 7', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('cfe1d546-4472-4085-868f-d6bfa935c39c', 'child', 2019);
insert into public.family_members (member_id, relationship, birth_year) values ('cfe1d546-4472-4085-868f-d6bfa935c39c', 'child', 2013);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('cfe1d546-4472-4085-868f-d6bfa935c39c', '2026-01-11', 25, 'bank_transfer', '2026-01-11', '2027-01-11');
insert into public.member_cards (member_id, issued_on, expires_on) values ('cfe1d546-4472-4085-868f-d6bfa935c39c', '2026-01-11', '2027-01-11');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('7bf73e2a-cc42-4eae-bd88-41b35731be7d', '2025-04-15', 'Lorena Carrero Zamora Muñoz Ríos', 'lorena.carrero.zamora.munoz.rios91@example.org', '+34 600 087 109', 'whatsapp',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('7bf73e2a-cc42-4eae-bd88-41b35731be7d', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('30450040-d767-43fe-9dc2-8afa1e485776', '2025-04-19', 'Lorena', 'Carrero Zamora Muñoz Ríos', 'lorena.carrero.zamora.munoz.rios91@example.org', '+34 600 087 109', '29903',
  'Hospitalet de LLobregat', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'whatsapp', 'active',
  null, '7bf73e2a-cc42-4eae-bd88-41b35731be7d', '2025-04-19', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '30450040-d767-43fe-9dc2-8afa1e485776', status = 'converted' where id = '7bf73e2a-cc42-4eae-bd88-41b35731be7d';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('30450040-d767-43fe-9dc2-8afa1e485776', 'Terrenos Jesús 99', false, 'in_progress', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('30450040-d767-43fe-9dc2-8afa1e485776', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6');
insert into public.family_members (member_id, relationship, birth_year) values ('30450040-d767-43fe-9dc2-8afa1e485776', 'child', 2024);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('30450040-d767-43fe-9dc2-8afa1e485776', '2025-04-19', 25, 'bank_transfer', '2025-04-19', '2026-04-19');
insert into public.member_cards (member_id, issued_on, expires_on) values ('30450040-d767-43fe-9dc2-8afa1e485776', '2025-04-19', '2026-04-19');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('65cd97dc-174d-4597-afaf-47d8f90e00ed', '2025-11-15', 'Rosa Alonso Alcaraz Lucero Covarrubias', 'rosa.alonso.alcaraz.lucero.covarrubias94@example.org', '+34 600 012 258', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('65cd97dc-174d-4597-afaf-47d8f90e00ed', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('b7131700-de40-405e-8359-9d5de3e557e3', '2025-11-26', 'Rosa', 'Alonso Alcaraz Lucero Covarrubias', 'rosa.alonso.alcaraz.lucero.covarrubias94@example.org', '+34 600 012 258', '52707',
  'Hospitalet de LLobregat', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'pending_payment',
  null, '65cd97dc-174d-4597-afaf-47d8f90e00ed', '2025-11-26', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'b7131700-de40-405e-8359-9d5de3e557e3', status = 'converted' where id = '65cd97dc-174d-4597-afaf-47d8f90e00ed';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('b7131700-de40-405e-8359-9d5de3e557e3', 'Riera Miguel, 34', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('b7131700-de40-405e-8359-9d5de3e557e3', 'child', 2015);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('0c9a3e5b-5108-4bcd-862a-12b290826521', '2026-08-01', 'Magdalena Aguilar Manzanares Figueroa Baca', 'magdalena.aguilar.manzanares.figueroa.baca4@example.org', '+34 600 059 873', 'in_person',
  true, 'email', 'discarded', now());
insert into public.contact_private (contact_id, message) values ('0c9a3e5b-5108-4bcd-862a-12b290826521', 'Needs help with housing assistance applications.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('8f38d898-be00-438e-b00b-3821af4e0ef9', '2025-07-03', 'Cristina Carrero Soliz Tapia Cárdenas', 'cristina.carrero.soliz.tapia.cardenas11@example.org', '+34 600 075 516', 'phone',
  true, 'email', 'discarded', now());
insert into public.contact_private (contact_id, message) values ('8f38d898-be00-438e-b00b-3821af4e0ef9', 'Asking for information about the single-parent family certificate.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('ee4e7bdd-fe61-4c5e-b463-1e7fc5f0e262', '2025-06-15', 'Ariadna Flores Grijalva Posada Cerda', 'ariadna.flores.grijalva.posada.cerda33@example.org', '+34 600 024 127', 'email',
  true, 'email', 'discarded', now());
insert into public.contact_private (contact_id, message) values ('ee4e7bdd-fe61-4c5e-b463-1e7fc5f0e262', 'Single parent with two children, asking about available support.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('3dba6013-f8fa-43fd-8143-927d18555e09', '2026-02-15', 'Rebeca Godínez Cotto Sedillo Estévez', 'rebeca.godinez.cotto.sedillo.estevez68@example.org', '+34 600 039 399', 'phone',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('3dba6013-f8fa-43fd-8143-927d18555e09', 'Wants to know about upcoming family activities.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('d4d06385-73c0-489d-97c2-aa0caa46f234', '2026-03-11', 'Reina Fernández Armendáriz Báez Menchaca', 'reina.fernandez.armendariz.baez.menchaca14@example.org', '+34 600 097 245', 'in_person',
  false, null, 'pending', now());
insert into public.contact_private (contact_id, message) values ('d4d06385-73c0-489d-97c2-aa0caa46f234', 'Single parent with two children, asking about available support.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('192a31fa-2e02-4a0a-b4ce-7110cf59caf9', '2025-01-07', 'Natalia Sierra Marroquín Delrío Villegas', 'natalia.sierra.marroquin.delrio.villegas2@example.org', '+34 600 078 310', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('192a31fa-2e02-4a0a-b4ce-7110cf59caf9', 'Needs help with housing assistance applications.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('5ca01d04-f61b-4651-ba62-616156a34ac1', '2025-11-20', 'Adriana Barraza Casares Apodaca Caraballo', 'adriana.barraza.casares.apodaca.caraballo58@example.org', '+34 600 017 392', 'in_person',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('5ca01d04-f61b-4651-ba62-616156a34ac1', 'Would like to join the association.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('e19d611b-6d9b-429c-ae5e-9f9dc609ab6b', '2025-04-05', 'Juana Rojo Delatorre Villaseñor Camarillo', 'juana.rojo.delatorre.villasenor.camarillo99@example.org', '+34 600 079 831', 'whatsapp',
  true, 'email', 'discarded', now());
insert into public.contact_private (contact_id, message) values ('e19d611b-6d9b-429c-ae5e-9f9dc609ab6b', 'Single parent with two children, asking about available support.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('1e3e62f9-2163-455a-aadd-d964857ca2e8', '2025-01-10', 'Antonia Ureña Moreno Avilés Godínez', 'antonia.urena.moreno.aviles.godinez50@example.org', '+34 600 017 664', 'web',
  false, null, 'pending', now());
insert into public.contact_private (contact_id, message) values ('1e3e62f9-2163-455a-aadd-d964857ca2e8', 'Needs help with housing assistance applications.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('e6ac31a1-d167-4ff6-af58-53ed5d6f06d7', '2025-04-08', 'Elena Salas Nava Rojas Olvera', 'elena.salas.nava.rojas.olvera37@example.org', '+34 600 024 673', 'web',
  false, null, 'pending', now());
insert into public.contact_private (contact_id, message) values ('e6ac31a1-d167-4ff6-af58-53ed5d6f06d7', 'Would like to join the association.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('3ebc89e1-78fa-4f94-9434-b841e10ba1b1', '2025-07-05', 'Alejandra Carrera Quintero Chavarría Terrazas', 'alejandra.carrera.quintero.chavarria.terrazas50@example.org', '+34 600 044 062', 'in_person',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('3ebc89e1-78fa-4f94-9434-b841e10ba1b1', 'Would like to join the association.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('d236e0f9-4e60-4b1f-ac9c-801a4da23988', '2026-09-16', 'Manuela Rodríguez Urías Ayala Carrasquillo', 'manuela.rodriguez.urias.ayala.carrasquillo65@example.org', '+34 600 069 807', 'in_person',
  false, null, 'pending', now());
insert into public.contact_private (contact_id, message) values ('d236e0f9-4e60-4b1f-ac9c-801a4da23988', 'Needs help with housing assistance applications.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('3e984e9f-6d35-4ae1-8460-f4d15d3b740e', '2026-09-21', 'Virginia Armendáriz Zayas Portillo Anaya', 'virginia.armendariz.zayas.portillo.anaya58@example.org', '+34 600 060 085', 'email',
  false, null, 'pending', now());
insert into public.contact_private (contact_id, message) values ('3e984e9f-6d35-4ae1-8460-f4d15d3b740e', 'Would like to join the association.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('476799c5-feff-4102-820b-bae0f3811522', '2025-10-12', 'Rosa Carrero Solorio Medrano Alonzo', 'rosa.carrero.solorio.medrano.alonzo65@example.org', '+34 600 022 203', 'in_person',
  true, 'email', 'discarded', now());
insert into public.contact_private (contact_id, message) values ('476799c5-feff-4102-820b-bae0f3811522', 'Wants to know about upcoming family activities.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('9b347315-3935-4c9d-8e91-40f64956a164', '2026-06-29', 'Berta Chacón Padrón Salas Benavides', 'berta.chacon.padron.salas.benavides28@example.org', '+34 600 000 725', 'in_person',
  true, 'email', 'discarded', now());
insert into public.contact_private (contact_id, message) values ('9b347315-3935-4c9d-8e91-40f64956a164', 'Asking for information about the single-parent family certificate.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('89a7aa11-6849-47b9-aebf-93e98f7faa22', '2025-02-18', 'Rosa Álvarez Jáquez Olivas Sisneros', 'rosa.alvarez.jaquez.olivas.sisneros5@example.org', '+34 600 003 319', 'whatsapp',
  true, 'email', 'discarded', now());
insert into public.contact_private (contact_id, message) values ('89a7aa11-6849-47b9-aebf-93e98f7faa22', 'Needs help with housing assistance applications.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('a21b6026-0450-4c89-92ec-394088ac849c', '2026-07-07', 'Carolina Mascareñas Beltrán León Montes', 'carolina.mascarenas.beltran.leon.montes12@example.org', '+34 600 042 540', 'email',
  false, null, 'pending', now());
insert into public.contact_private (contact_id, message) values ('a21b6026-0450-4c89-92ec-394088ac849c', 'Asking for information about the single-parent family certificate.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('8f9c6c2b-0577-447a-a702-1c2e5d9fbff6', '2026-03-04', 'Marisol Enríquez Cadena Lozada Puga', 'marisol.enriquez.cadena.lozada.puga91@example.org', '+34 600 073 259', 'phone',
  true, 'email', 'discarded', now());
insert into public.contact_private (contact_id, message) values ('8f9c6c2b-0577-447a-a702-1c2e5d9fbff6', 'Asking for information about the single-parent family certificate.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('4be3cb45-3874-4926-9ab0-bc5bb63763fb', '2026-05-04', 'Pilar Zarate Sepúlveda Venegas Laboy', 'pilar.zarate.sepulveda.venegas.laboy71@example.org', '+34 600 002 891', 'email',
  true, 'email', 'contacted', now());
insert into public.contact_private (contact_id, message) values ('4be3cb45-3874-4926-9ab0-bc5bb63763fb', 'Asking for information about the single-parent family certificate.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status, gdpr_consent_at)
values ('8012747a-1bca-49ee-aad0-c27093ba3e1d', '2026-03-13', 'Teresa Benavídez Ureña Tejeda Acosta', 'teresa.benavidez.urena.tejeda.acosta88@example.org', '+34 600 091 770', 'in_person',
  false, null, 'pending', now());
insert into public.contact_private (contact_id, message) values ('8012747a-1bca-49ee-aad0-c27093ba3e1d', 'Wants to know about upcoming family activities.');
select setval('public.member_number_seq', (select max(member_number) from public.members));

insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('5615eaf3-7143-49a1-88c4-f0ffa1b6e15f', '2026-10-08',
  null, 'Concepción Collado Peña',
  'female',
  array['whatsapp']::public.channel[], false, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('5615eaf3-7143-49a1-88c4-f0ffa1b6e15f', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('5615eaf3-7143-49a1-88c4-f0ffa1b6e15f', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('5615eaf3-7143-49a1-88c4-f0ffa1b6e15f', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('d5311400-d562-478f-91c7-5cea83742482', '2026-01-15',
  '7ef3d61f-6519-4a84-b14e-6512089862e8', null,
  'female',
  array['in_person']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('d5311400-d562-478f-91c7-5cea83742482', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('d5311400-d562-478f-91c7-5cea83742482', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('79efa955-c635-4bbe-bbea-edc0d2b07d79', '2026-10-18',
  'e914c213-a79a-4fbb-adb4-8c88bf8729e2', null,
  'female',
  array['in_person']::public.channel[], true, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('79efa955-c635-4bbe-bbea-edc0d2b07d79', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('79efa955-c635-4bbe-bbea-edc0d2b07d79', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('79efa955-c635-4bbe-bbea-edc0d2b07d79', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('79efa955-c635-4bbe-bbea-edc0d2b07d79', '23729148-9a0c-441b-b355-41e8e9dd04d8');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('189539de-3b54-4cff-9f3b-e4f810bfbe9a', '2026-09-29',
  '10ad0604-ea9a-48e9-9595-832ef211224b', null,
  'female',
  array['web']::public.channel[], false, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('189539de-3b54-4cff-9f3b-e4f810bfbe9a', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('189539de-3b54-4cff-9f3b-e4f810bfbe9a', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('9c74a95b-0a7f-49a3-bca4-2fb7b069b6e1', '2026-03-08',
  null, 'Hernán Uribe Velázquez',
  'female',
  array['email']::public.channel[], false, false,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('9c74a95b-0a7f-49a3-bca4-2fb7b069b6e1', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('9c74a95b-0a7f-49a3-bca4-2fb7b069b6e1', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('9c74a95b-0a7f-49a3-bca4-2fb7b069b6e1', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('9c74a95b-0a7f-49a3-bca4-2fb7b069b6e1', '23729148-9a0c-441b-b355-41e8e9dd04d8');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('01702eb6-5001-4092-af28-d89f9d7c2ab8', '2026-07-29',
  '3825b5ab-8fc0-476d-83f0-381764ff5533', null,
  'female',
  array['in_person']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('01702eb6-5001-4092-af28-d89f9d7c2ab8', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('01702eb6-5001-4092-af28-d89f9d7c2ab8', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('bfb3dd1b-5d65-41b4-bd9a-6054c3e63832', '2026-07-29',
  '30450040-d767-43fe-9dc2-8afa1e485776', null,
  'male',
  array['web']::public.channel[], false, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('bfb3dd1b-5d65-41b4-bd9a-6054c3e63832', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('bfb3dd1b-5d65-41b4-bd9a-6054c3e63832', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6434e1e2-ff55-41c1-a181-41b0b60428ca', '2026-08-16',
  '78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', null,
  'female',
  array['whatsapp']::public.channel[], false, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('6434e1e2-ff55-41c1-a181-41b0b60428ca', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6434e1e2-ff55-41c1-a181-41b0b60428ca', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('6434e1e2-ff55-41c1-a181-41b0b60428ca', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('89e431e1-cdd5-4450-8129-f0b8564f052c', '2026-03-24',
  'cfe1d546-4472-4085-868f-d6bfa935c39c', null,
  'female',
  array['email']::public.channel[], true, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('89e431e1-cdd5-4450-8129-f0b8564f052c', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('89e431e1-cdd5-4450-8129-f0b8564f052c', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('9c55d2bd-6b0f-48fb-aa61-273cbe855012', '2026-04-24',
  null, 'Mateo León Regalado',
  'female',
  array['web']::public.channel[], true, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('9c55d2bd-6b0f-48fb-aa61-273cbe855012', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('9c55d2bd-6b0f-48fb-aa61-273cbe855012', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8219a38c-27e7-4817-b6ae-308fe58df9a7', '2026-11-04',
  '8bd9eadc-7491-458f-9592-11542743f706', null,
  'female',
  array['web']::public.channel[], true, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('8219a38c-27e7-4817-b6ae-308fe58df9a7', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8219a38c-27e7-4817-b6ae-308fe58df9a7', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('8219a38c-27e7-4817-b6ae-308fe58df9a7', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('0f71a094-ff6b-4c9d-8a65-543e68c9f53f', '2026-11-02',
  'b9dfef2b-0aa2-4f8a-8704-070ac1382ccb', null,
  'female',
  array['phone']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('0f71a094-ff6b-4c9d-8a65-543e68c9f53f', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('0f71a094-ff6b-4c9d-8a65-543e68c9f53f', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('0f71a094-ff6b-4c9d-8a65-543e68c9f53f', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('3bd6ac56-0daf-4ac0-b055-a22f29cc719c', '2026-09-27',
  '83b4afda-5a99-4b72-8d50-40992d29395b', null,
  'female',
  array['web']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('3bd6ac56-0daf-4ac0-b055-a22f29cc719c', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('3bd6ac56-0daf-4ac0-b055-a22f29cc719c', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('a596d19e-0636-4aef-b8ad-789112d3f5a9', '2026-07-08',
  '8285f3ce-26d9-4378-9557-c1b285eee4f7', null,
  'female',
  array['in_person']::public.channel[], true, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('a596d19e-0636-4aef-b8ad-789112d3f5a9', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('a596d19e-0636-4aef-b8ad-789112d3f5a9', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('bad032a3-7fe7-40fd-9e13-5a7528ae2cee', '2026-06-25',
  '15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', null,
  'female',
  array['phone']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('bad032a3-7fe7-40fd-9e13-5a7528ae2cee', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('bad032a3-7fe7-40fd-9e13-5a7528ae2cee', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('fb7fd1a6-8e5c-4590-8533-b82b7df7db75', '2026-11-14',
  null, 'Maica Aguayo Bustos',
  'female',
  array['web']::public.channel[], false, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('fb7fd1a6-8e5c-4590-8533-b82b7df7db75', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('fb7fd1a6-8e5c-4590-8533-b82b7df7db75', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('fb7fd1a6-8e5c-4590-8533-b82b7df7db75', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('fb7fd1a6-8e5c-4590-8533-b82b7df7db75', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('a2b2d138-edf1-4ad1-bd0e-6258b3ad6a11', '2026-09-28',
  '15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', null,
  'female',
  array['phone']::public.channel[], true, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('a2b2d138-edf1-4ad1-bd0e-6258b3ad6a11', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('a2b2d138-edf1-4ad1-bd0e-6258b3ad6a11', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('a2b2d138-edf1-4ad1-bd0e-6258b3ad6a11', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('a2b2d138-edf1-4ad1-bd0e-6258b3ad6a11', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1fa7acd5-009c-42af-9f48-6fcbee6b5af3', '2026-01-20',
  'db8c3ccc-cfc0-4787-9151-98578a52708a', null,
  'female',
  array['phone']::public.channel[], false, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('1fa7acd5-009c-42af-9f48-6fcbee6b5af3', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1fa7acd5-009c-42af-9f48-6fcbee6b5af3', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('1fa7acd5-009c-42af-9f48-6fcbee6b5af3', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('b6ffdcc3-2f3a-4d01-ac2f-95743c219858', '2026-02-24',
  '78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', null,
  'female',
  array['email']::public.channel[], false, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('b6ffdcc3-2f3a-4d01-ac2f-95743c219858', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('b6ffdcc3-2f3a-4d01-ac2f-95743c219858', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('f91a21ad-8339-45a7-a82e-261a63233116', '2026-11-10',
  '68c23101-0b2a-4e68-a2b9-81774fad7a89', null,
  'male',
  array['web']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('f91a21ad-8339-45a7-a82e-261a63233116', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('f91a21ad-8339-45a7-a82e-261a63233116', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('f91a21ad-8339-45a7-a82e-261a63233116', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('0b67df97-23de-4d4f-966a-f0dcaf271f9c', '2026-10-05',
  'b7131700-de40-405e-8359-9d5de3e557e3', null,
  'male',
  array['web']::public.channel[], true, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('0b67df97-23de-4d4f-966a-f0dcaf271f9c', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('0b67df97-23de-4d4f-966a-f0dcaf271f9c', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('0b67df97-23de-4d4f-966a-f0dcaf271f9c', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6e03be88-7631-455d-af7d-892575603518', '2026-01-26',
  null, 'Natalia Olivo Castro',
  'female',
  array['web']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('6e03be88-7631-455d-af7d-892575603518', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6e03be88-7631-455d-af7d-892575603518', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('6e03be88-7631-455d-af7d-892575603518', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('98ce0a29-e64b-4fe2-9bca-4c0f479db932', '2026-10-03',
  'ff35e994-4f44-4eb8-b72f-742fb462a673', null,
  'female',
  array['phone']::public.channel[], false, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('98ce0a29-e64b-4fe2-9bca-4c0f479db932', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('98ce0a29-e64b-4fe2-9bca-4c0f479db932', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('b465de43-e667-4c51-8b12-63051f1d2e97', '2026-02-26',
  null, 'Hernán Pedraza Saiz',
  'female',
  array['in_person']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('b465de43-e667-4c51-8b12-63051f1d2e97', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('b465de43-e667-4c51-8b12-63051f1d2e97', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('b465de43-e667-4c51-8b12-63051f1d2e97', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('12fdc9b1-e3db-4a43-829b-35fae2f66447', '2026-10-10',
  'fa4d7032-7285-423c-8ade-06564f6d9057', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('12fdc9b1-e3db-4a43-829b-35fae2f66447', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('12fdc9b1-e3db-4a43-829b-35fae2f66447', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('12fdc9b1-e3db-4a43-829b-35fae2f66447', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('dc297dfd-90dd-41c9-b323-4f4901806fc6', '2026-07-29',
  '21c481e6-b3aa-4937-87cf-8ea1e69938b9', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('dc297dfd-90dd-41c9-b323-4f4901806fc6', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('dc297dfd-90dd-41c9-b323-4f4901806fc6', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('dc297dfd-90dd-41c9-b323-4f4901806fc6', '23729148-9a0c-441b-b355-41e8e9dd04d8');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', '2026-04-29',
  'be736b3c-c5e9-4275-a68b-d7fa73cfc5f4', null,
  'female',
  array['web']::public.channel[], true, false,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ef6cf28e-7f05-41ca-b5e2-b25fec642e49', '2026-11-25',
  '36016dcd-0ac6-4c21-9664-dfc1e5f4f671', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('ef6cf28e-7f05-41ca-b5e2-b25fec642e49', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ef6cf28e-7f05-41ca-b5e2-b25fec642e49', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('878dbf41-fd24-4626-9476-4e77c9932c8e', '2026-09-24',
  null, 'Samuel Ureña Tejada',
  'male',
  array['in_person']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('878dbf41-fd24-4626-9476-4e77c9932c8e', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('878dbf41-fd24-4626-9476-4e77c9932c8e', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('878dbf41-fd24-4626-9476-4e77c9932c8e', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('7d5003bf-7350-4800-acb2-01ba302eaecf', '2026-05-20',
  '211cd728-7f44-497f-b326-04653af24bee', null,
  'female',
  array['web']::public.channel[], true, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('7d5003bf-7350-4800-acb2-01ba302eaecf', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('7d5003bf-7350-4800-acb2-01ba302eaecf', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('d9cb14ee-34fe-43e5-8cb5-75a38e1c48b8', '2026-06-09',
  '9928ffb6-6a44-4ed3-a4c9-d6f395ecf73e', null,
  'female',
  array['web']::public.channel[], true, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('d9cb14ee-34fe-43e5-8cb5-75a38e1c48b8', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('d9cb14ee-34fe-43e5-8cb5-75a38e1c48b8', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('d9cb14ee-34fe-43e5-8cb5-75a38e1c48b8', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('3593be01-9d05-415c-92b6-d09e3b303c87', '2026-02-27',
  null, 'Laura Lira Velasco',
  'female',
  array['email']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('3593be01-9d05-415c-92b6-d09e3b303c87', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('3593be01-9d05-415c-92b6-d09e3b303c87', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('3593be01-9d05-415c-92b6-d09e3b303c87', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('f17bc718-407e-4287-a7c4-d8fd87ebf840', '2026-10-02',
  '8285f3ce-26d9-4378-9557-c1b285eee4f7', null,
  'female',
  array['whatsapp']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('f17bc718-407e-4287-a7c4-d8fd87ebf840', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('f17bc718-407e-4287-a7c4-d8fd87ebf840', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2bdea7aa-34eb-4306-9cf0-9a0c2f7510ee', '2026-08-04',
  null, 'Lucas Segovia Guillén',
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('2bdea7aa-34eb-4306-9cf0-9a0c2f7510ee', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2bdea7aa-34eb-4306-9cf0-9a0c2f7510ee', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('2bdea7aa-34eb-4306-9cf0-9a0c2f7510ee', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('97457c11-c954-492b-aa58-2088bad567ff', '2026-06-30',
  null, 'Sra. María del Carmen Rubio Zarate',
  'female',
  array['web']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('97457c11-c954-492b-aa58-2088bad567ff', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('97457c11-c954-492b-aa58-2088bad567ff', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('97457c11-c954-492b-aa58-2088bad567ff', '22b3eb46-36c9-4428-9060-8ff432b2c263');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('48ee6979-6004-44f5-952f-5d78352fdbb8', '2026-09-09',
  'cfe1d546-4472-4085-868f-d6bfa935c39c', null,
  'female',
  array['in_person']::public.channel[], false, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('48ee6979-6004-44f5-952f-5d78352fdbb8', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('48ee6979-6004-44f5-952f-5d78352fdbb8', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('48ee6979-6004-44f5-952f-5d78352fdbb8', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('3869c150-9387-4b25-992b-e390afbfdc81', '2026-06-19',
  '78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', null,
  'female',
  array['in_person']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('3869c150-9387-4b25-992b-e390afbfdc81', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('3869c150-9387-4b25-992b-e390afbfdc81', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('5713af34-00da-4918-9dea-9033d45164fa', '2026-01-27',
  '10ad0604-ea9a-48e9-9595-832ef211224b', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('5713af34-00da-4918-9dea-9033d45164fa', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('5713af34-00da-4918-9dea-9033d45164fa', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('5713af34-00da-4918-9dea-9033d45164fa', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('5713af34-00da-4918-9dea-9033d45164fa', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1948470e-b5f1-4396-963e-07b47c46e560', '2026-08-14',
  'd9080219-14ce-4615-bbc2-24b1dba1ab8c', null,
  'female',
  array['in_person']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('1948470e-b5f1-4396-963e-07b47c46e560', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1948470e-b5f1-4396-963e-07b47c46e560', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('1948470e-b5f1-4396-963e-07b47c46e560', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('165cd9e8-cec4-4de4-acf3-5da4f57c36ad', '2026-09-17',
  'f98e9827-0a83-49b4-a1e5-69f0e756e4d3', null,
  'female',
  array['in_person']::public.channel[], true, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('165cd9e8-cec4-4de4-acf3-5da4f57c36ad', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('165cd9e8-cec4-4de4-acf3-5da4f57c36ad', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('53652c36-98e7-4126-916c-fe12195fd0e5', '2026-03-23',
  null, 'David Altamirano Luevano',
  'female',
  array['whatsapp']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('53652c36-98e7-4126-916c-fe12195fd0e5', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('53652c36-98e7-4126-916c-fe12195fd0e5', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('60689b04-000d-44b9-ae1b-8f31a9f88cf1', '2026-07-07',
  null, 'Esperanza Nava Carbajal',
  'female',
  array['email']::public.channel[], false, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('60689b04-000d-44b9-ae1b-8f31a9f88cf1', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('60689b04-000d-44b9-ae1b-8f31a9f88cf1', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('60689b04-000d-44b9-ae1b-8f31a9f88cf1', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6ce12bce-84f5-4594-bc99-5261ca5f85b2', '2026-11-18',
  '8bd9eadc-7491-458f-9592-11542743f706', null,
  'female',
  array['email']::public.channel[], false, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('6ce12bce-84f5-4594-bc99-5261ca5f85b2', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6ce12bce-84f5-4594-bc99-5261ca5f85b2', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('5fd6d1d9-d636-4dfa-ba46-30f24e8a3660', '2026-06-16',
  null, 'Jerónimo Fuentes Ruíz',
  'female',
  array['in_person']::public.channel[], false, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('5fd6d1d9-d636-4dfa-ba46-30f24e8a3660', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('5fd6d1d9-d636-4dfa-ba46-30f24e8a3660', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('5fd6d1d9-d636-4dfa-ba46-30f24e8a3660', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('46f0c237-8b64-4db7-b65c-c98b06e44f9c', '2026-01-12',
  null, 'Alfredo Murillo Gallardo',
  'female',
  array['in_person']::public.channel[], false, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('46f0c237-8b64-4db7-b65c-c98b06e44f9c', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('46f0c237-8b64-4db7-b65c-c98b06e44f9c', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('b5adec00-0016-4169-a1ed-b9223f4220ba', '2026-01-19',
  'ce27e676-cb58-4b01-9a29-ebfbb95ebeab', null,
  'female',
  array['in_person']::public.channel[], false, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('b5adec00-0016-4169-a1ed-b9223f4220ba', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('b5adec00-0016-4169-a1ed-b9223f4220ba', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6eebe821-2246-4cae-9710-8688b6802bfe', '2026-05-12',
  '83b4afda-5a99-4b72-8d50-40992d29395b', null,
  'female',
  array['in_person']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('6eebe821-2246-4cae-9710-8688b6802bfe', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6eebe821-2246-4cae-9710-8688b6802bfe', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('6eebe821-2246-4cae-9710-8688b6802bfe', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('d5c88858-627c-4dca-b377-0a8b25f14fc1', '2026-08-02',
  '7ef3d61f-6519-4a84-b14e-6512089862e8', null,
  'female',
  array['in_person']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('d5c88858-627c-4dca-b377-0a8b25f14fc1', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('d5c88858-627c-4dca-b377-0a8b25f14fc1', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', '2026-10-18',
  'e914c213-a79a-4fbb-adb4-8c88bf8729e2', null,
  'female',
  array['phone']::public.channel[], false, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', 'e91210a8-bf2c-443e-97d1-d0c4a92d12fb');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('44e46542-c9d7-4969-b534-2d086af57baa', '2026-10-30',
  'd9080219-14ce-4615-bbc2-24b1dba1ab8c', null,
  'female',
  array['email']::public.channel[], false, false,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('44e46542-c9d7-4969-b534-2d086af57baa', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('44e46542-c9d7-4969-b534-2d086af57baa', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('44e46542-c9d7-4969-b534-2d086af57baa', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('44e46542-c9d7-4969-b534-2d086af57baa', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('44e46542-c9d7-4969-b534-2d086af57baa', 'e91210a8-bf2c-443e-97d1-d0c4a92d12fb');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2f5ee857-5f99-4630-a5bd-81b5cfc23c19', '2026-06-24',
  null, 'Marcela Casas Ibarra',
  'female',
  array['phone']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('2f5ee857-5f99-4630-a5bd-81b5cfc23c19', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2f5ee857-5f99-4630-a5bd-81b5cfc23c19', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4fe71e6e-a435-4c30-b4db-28303ca019dc', '2026-01-24',
  'be736b3c-c5e9-4275-a68b-d7fa73cfc5f4', null,
  'female',
  array['in_person']::public.channel[], true, true,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('4fe71e6e-a435-4c30-b4db-28303ca019dc', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4fe71e6e-a435-4c30-b4db-28303ca019dc', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('7935f415-af80-407c-ab27-28ee0489ca92', '2026-01-10',
  'e92860cf-ff0c-4b4e-8ce3-73d063e577d5', null,
  'female',
  array['phone']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('7935f415-af80-407c-ab27-28ee0489ca92', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('7935f415-af80-407c-ab27-28ee0489ca92', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('7935f415-af80-407c-ab27-28ee0489ca92', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('7935f415-af80-407c-ab27-28ee0489ca92', '23729148-9a0c-441b-b355-41e8e9dd04d8');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', '2026-03-20',
  '15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ab063c89-bcff-4cfc-ad93-52c305474ec9', '2026-06-16',
  '7cd1f9bf-26c2-43f1-9994-f3385ac17c3c', null,
  'female',
  array['email']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('ab063c89-bcff-4cfc-ad93-52c305474ec9', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ab063c89-bcff-4cfc-ad93-52c305474ec9', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('ab063c89-bcff-4cfc-ad93-52c305474ec9', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('90528529-0a5f-4cad-9234-64402fc7258a', '2026-11-09',
  '476bc2a8-f759-43f3-8888-231df90338ab', null,
  'female',
  array['email']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('90528529-0a5f-4cad-9234-64402fc7258a', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('90528529-0a5f-4cad-9234-64402fc7258a', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('90528529-0a5f-4cad-9234-64402fc7258a', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('5aebb14e-854d-4138-9d24-0ab30718a6f4', '2026-02-03',
  null, 'Gilberto Benavídez Alejandro',
  'male',
  array['phone']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('5aebb14e-854d-4138-9d24-0ab30718a6f4', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('5aebb14e-854d-4138-9d24-0ab30718a6f4', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('5aebb14e-854d-4138-9d24-0ab30718a6f4', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('faf3b362-f15f-4103-bcef-1761ffe961a0', '2026-08-11',
  '5925b530-8fe6-4cf2-9022-970bddaeb3f1', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('faf3b362-f15f-4103-bcef-1761ffe961a0', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('faf3b362-f15f-4103-bcef-1761ffe961a0', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2dee4c46-de29-4746-a6cb-9689071223d6', '2026-09-28',
  'd9080219-14ce-4615-bbc2-24b1dba1ab8c', null,
  'female',
  array['phone']::public.channel[], true, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('2dee4c46-de29-4746-a6cb-9689071223d6', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2dee4c46-de29-4746-a6cb-9689071223d6', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('2dee4c46-de29-4746-a6cb-9689071223d6', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('2dee4c46-de29-4746-a6cb-9689071223d6', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('301d286a-879c-4804-a769-770ac6e1857e', '2026-07-09',
  '9597e041-1fa4-4c60-bf4d-09e232d354ca', null,
  'female',
  array['email']::public.channel[], false, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('301d286a-879c-4804-a769-770ac6e1857e', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('301d286a-879c-4804-a769-770ac6e1857e', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('301d286a-879c-4804-a769-770ac6e1857e', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('d57d089d-afe1-4817-87aa-a91ee4b268c5', '2026-01-21',
  '2c1269fd-bc84-4e66-a6ae-b8dac16f1118', null,
  'female',
  array['in_person']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('d57d089d-afe1-4817-87aa-a91ee4b268c5', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('d57d089d-afe1-4817-87aa-a91ee4b268c5', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('d57d089d-afe1-4817-87aa-a91ee4b268c5', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('34cc3a2a-d748-443d-afe4-5bee07183573', '2026-01-15',
  '7ef3d61f-6519-4a84-b14e-6512089862e8', null,
  'female',
  array['in_person']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('34cc3a2a-d748-443d-afe4-5bee07183573', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('34cc3a2a-d748-443d-afe4-5bee07183573', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4dac1844-d46e-4026-8fb4-9b9c3f1b744b', '2026-11-03',
  '2c1269fd-bc84-4e66-a6ae-b8dac16f1118', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('4dac1844-d46e-4026-8fb4-9b9c3f1b744b', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4dac1844-d46e-4026-8fb4-9b9c3f1b744b', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('4dac1844-d46e-4026-8fb4-9b9c3f1b744b', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ced0a31c-8e03-47db-a81c-4a78c44e24ba', '2026-09-07',
  'db8c3ccc-cfc0-4787-9151-98578a52708a', null,
  'female',
  array['email']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('ced0a31c-8e03-47db-a81c-4a78c44e24ba', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ced0a31c-8e03-47db-a81c-4a78c44e24ba', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('ced0a31c-8e03-47db-a81c-4a78c44e24ba', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('25433c03-2e2d-4fdb-91e7-1dbadf623068', '2026-06-10',
  '18e021ee-418b-43c1-ac99-fe0af6acc6b6', null,
  'male',
  array['web']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('25433c03-2e2d-4fdb-91e7-1dbadf623068', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('25433c03-2e2d-4fdb-91e7-1dbadf623068', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('a15e0e67-a507-44f9-92a1-0e757fbf9eca', '2026-09-01',
  'ce27e676-cb58-4b01-9a29-ebfbb95ebeab', null,
  'male',
  array['email']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('a15e0e67-a507-44f9-92a1-0e757fbf9eca', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('a15e0e67-a507-44f9-92a1-0e757fbf9eca', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('e84366a1-7209-47dc-ae0d-7c21cbda9607', '2026-06-23',
  'f52132a1-7b60-46db-93ef-f3b3efe14275', null,
  'male',
  array['in_person']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('e84366a1-7209-47dc-ae0d-7c21cbda9607', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('e84366a1-7209-47dc-ae0d-7c21cbda9607', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('e84366a1-7209-47dc-ae0d-7c21cbda9607', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1cce953b-b7fb-41c7-b336-61fc487a278e', '2026-04-15',
  '78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', null,
  'female',
  array['email']::public.channel[], true, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('1cce953b-b7fb-41c7-b336-61fc487a278e', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1cce953b-b7fb-41c7-b336-61fc487a278e', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('1cce953b-b7fb-41c7-b336-61fc487a278e', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', '2026-08-27',
  null, 'Sra. María de los Ángeles Jáquez Cavazos',
  'female',
  array['email']::public.channel[], false, false,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', '23729148-9a0c-441b-b355-41e8e9dd04d8');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', '2026-02-01',
  'be736b3c-c5e9-4275-a68b-d7fa73cfc5f4', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('c7f330a7-515e-4d7d-89af-ea760db0f250', '2026-06-05',
  'd9080219-14ce-4615-bbc2-24b1dba1ab8c', null,
  'male',
  array['whatsapp']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('c7f330a7-515e-4d7d-89af-ea760db0f250', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('c7f330a7-515e-4d7d-89af-ea760db0f250', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('c7f330a7-515e-4d7d-89af-ea760db0f250', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('e1257958-e176-400c-9f4a-9d1676b79256', '2026-06-09',
  '68c23101-0b2a-4e68-a2b9-81774fad7a89', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('e1257958-e176-400c-9f4a-9d1676b79256', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('e1257958-e176-400c-9f4a-9d1676b79256', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('e1257958-e176-400c-9f4a-9d1676b79256', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('466cac9b-05d9-449e-af37-6cebd50c65e5', '2026-07-25',
  null, 'Mayte Reyes Nava',
  'female',
  array['whatsapp']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('466cac9b-05d9-449e-af37-6cebd50c65e5', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('466cac9b-05d9-449e-af37-6cebd50c65e5', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('466cac9b-05d9-449e-af37-6cebd50c65e5', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('466cac9b-05d9-449e-af37-6cebd50c65e5', '22b3eb46-36c9-4428-9060-8ff432b2c263');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('053ff017-abb2-45a6-95d6-26a2f3750fbd', '2026-01-07',
  '2c1269fd-bc84-4e66-a6ae-b8dac16f1118', null,
  'female',
  array['in_person']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('053ff017-abb2-45a6-95d6-26a2f3750fbd', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('053ff017-abb2-45a6-95d6-26a2f3750fbd', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('053ff017-abb2-45a6-95d6-26a2f3750fbd', 'e91210a8-bf2c-443e-97d1-d0c4a92d12fb');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('9c463fe7-c61c-4e68-b4f0-22887183af64', '2026-11-18',
  '8bd9eadc-7491-458f-9592-11542743f706', null,
  'female',
  array['web']::public.channel[], true, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('9c463fe7-c61c-4e68-b4f0-22887183af64', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('9c463fe7-c61c-4e68-b4f0-22887183af64', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8367ba97-3388-492b-9dd3-338718163256', '2026-07-06',
  null, 'Lola Hernández Polanco',
  'female',
  array['whatsapp']::public.channel[], false, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('8367ba97-3388-492b-9dd3-338718163256', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8367ba97-3388-492b-9dd3-338718163256', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('24995772-c945-46a2-a2cf-4a64d7c8b43d', '2026-05-02',
  'ce27e676-cb58-4b01-9a29-ebfbb95ebeab', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('24995772-c945-46a2-a2cf-4a64d7c8b43d', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('24995772-c945-46a2-a2cf-4a64d7c8b43d', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('24995772-c945-46a2-a2cf-4a64d7c8b43d', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2001cdb9-d944-4265-8ffd-5470991d7510', '2026-10-17',
  null, 'José Emilio Jaramillo Limón',
  'female',
  array['phone']::public.channel[], true, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('2001cdb9-d944-4265-8ffd-5470991d7510', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2001cdb9-d944-4265-8ffd-5470991d7510', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('2001cdb9-d944-4265-8ffd-5470991d7510', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', '2026-05-28',
  'ce27e676-cb58-4b01-9a29-ebfbb95ebeab', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ad6c66ee-f346-460b-a13e-8dea9656646b', '2026-11-27',
  '3d7eeb60-d5fa-4f9a-88a0-cb8c5b5c370d', null,
  'male',
  array['in_person']::public.channel[], false, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('ad6c66ee-f346-460b-a13e-8dea9656646b', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ad6c66ee-f346-460b-a13e-8dea9656646b', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('78ed0e59-cae2-42e7-9967-d563995fb832', '2026-02-08',
  '15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', null,
  'female',
  array['phone']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('78ed0e59-cae2-42e7-9967-d563995fb832', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('78ed0e59-cae2-42e7-9967-d563995fb832', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('92556cfc-7197-4724-87c4-3b2660430c1e', '2026-07-21',
  'b7131700-de40-405e-8359-9d5de3e557e3', null,
  'female',
  array['web']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('92556cfc-7197-4724-87c4-3b2660430c1e', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('92556cfc-7197-4724-87c4-3b2660430c1e', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('92556cfc-7197-4724-87c4-3b2660430c1e', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('92556cfc-7197-4724-87c4-3b2660430c1e', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', '2026-02-06',
  '18e021ee-418b-43c1-ac99-fe0af6acc6b6', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', 'e91210a8-bf2c-443e-97d1-d0c4a92d12fb');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6993cb15-080b-4236-ac60-9d89d5861f21', '2026-01-09',
  null, 'José Zamudio Quintanilla',
  'female',
  array['email']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('6993cb15-080b-4236-ac60-9d89d5861f21', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6993cb15-080b-4236-ac60-9d89d5861f21', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('6993cb15-080b-4236-ac60-9d89d5861f21', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('6993cb15-080b-4236-ac60-9d89d5861f21', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('6993cb15-080b-4236-ac60-9d89d5861f21', 'e91210a8-bf2c-443e-97d1-d0c4a92d12fb');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', '2026-07-01',
  '3825b5ab-8fc0-476d-83f0-381764ff5533', null,
  'female',
  array['email']::public.channel[], false, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', '22b3eb46-36c9-4428-9060-8ff432b2c263');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('81db9345-ed81-42f0-b4dc-ad82c172667c', '2026-03-22',
  '2c1269fd-bc84-4e66-a6ae-b8dac16f1118', null,
  'female',
  array['phone']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('81db9345-ed81-42f0-b4dc-ad82c172667c', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('81db9345-ed81-42f0-b4dc-ad82c172667c', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('81db9345-ed81-42f0-b4dc-ad82c172667c', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('81db9345-ed81-42f0-b4dc-ad82c172667c', '22b3eb46-36c9-4428-9060-8ff432b2c263');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('11fbb72a-bb57-42fd-9a0c-a0d826d1d5b3', '2026-11-24',
  'db8c3ccc-cfc0-4787-9151-98578a52708a', null,
  'female',
  array['email']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('11fbb72a-bb57-42fd-9a0c-a0d826d1d5b3', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('11fbb72a-bb57-42fd-9a0c-a0d826d1d5b3', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('11fbb72a-bb57-42fd-9a0c-a0d826d1d5b3', 'e91210a8-bf2c-443e-97d1-d0c4a92d12fb');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', '2026-11-03',
  'b9dfef2b-0aa2-4f8a-8704-070ac1382ccb', null,
  'female',
  array['email']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('9b325025-4d3f-4714-93af-ec2da69465d1', '2026-01-15',
  null, 'Sr. Hugo Cerda Bermúdez',
  'female',
  array['phone']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('9b325025-4d3f-4714-93af-ec2da69465d1', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('9b325025-4d3f-4714-93af-ec2da69465d1', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('9b325025-4d3f-4714-93af-ec2da69465d1', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('9b325025-4d3f-4714-93af-ec2da69465d1', 'e91210a8-bf2c-443e-97d1-d0c4a92d12fb');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('90a57b40-2190-45a7-8044-7408851e5adb', '2026-06-27',
  '8285f3ce-26d9-4378-9557-c1b285eee4f7', null,
  'female',
  array['web']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('90a57b40-2190-45a7-8044-7408851e5adb', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('90a57b40-2190-45a7-8044-7408851e5adb', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('90a57b40-2190-45a7-8044-7408851e5adb', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('0ff50234-b2e6-461f-8fa7-fde60dc8b348', '2026-08-07',
  '9928ffb6-6a44-4ed3-a4c9-d6f395ecf73e', null,
  'female',
  array['whatsapp']::public.channel[], false, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('0ff50234-b2e6-461f-8fa7-fde60dc8b348', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('0ff50234-b2e6-461f-8fa7-fde60dc8b348', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('0ff50234-b2e6-461f-8fa7-fde60dc8b348', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8719352b-924a-4f3f-a088-9d530d83e989', '2026-01-03',
  'ebad8a87-046c-405d-8a5f-1d89c6462017', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('8719352b-924a-4f3f-a088-9d530d83e989', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8719352b-924a-4f3f-a088-9d530d83e989', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('8719352b-924a-4f3f-a088-9d530d83e989', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('db9aac25-6759-4772-9815-76eac5cae4de', '2026-07-16',
  null, 'Rafael Guardado Meraz',
  'female',
  array['email']::public.channel[], true, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('db9aac25-6759-4772-9815-76eac5cae4de', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('db9aac25-6759-4772-9815-76eac5cae4de', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('db9aac25-6759-4772-9815-76eac5cae4de', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('db9aac25-6759-4772-9815-76eac5cae4de', '23729148-9a0c-441b-b355-41e8e9dd04d8');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('59529551-dcdf-40c1-a74a-7438405446e6', '2026-10-03',
  '476bc2a8-f759-43f3-8888-231df90338ab', null,
  'male',
  array['email']::public.channel[], false, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('59529551-dcdf-40c1-a74a-7438405446e6', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('59529551-dcdf-40c1-a74a-7438405446e6', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('59529551-dcdf-40c1-a74a-7438405446e6', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('54fbfc96-672d-402d-857e-93d969019836', '2026-02-17',
  'fa4d7032-7285-423c-8ade-06564f6d9057', null,
  'female',
  array['in_person']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('54fbfc96-672d-402d-857e-93d969019836', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('54fbfc96-672d-402d-857e-93d969019836', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('54fbfc96-672d-402d-857e-93d969019836', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('9a2098ef-0e23-431e-aca5-32861a200a1e', '2026-05-08',
  'db8c3ccc-cfc0-4787-9151-98578a52708a', null,
  'female',
  array['in_person']::public.channel[], false, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('9a2098ef-0e23-431e-aca5-32861a200a1e', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('9a2098ef-0e23-431e-aca5-32861a200a1e', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4848e97b-3914-42c7-b1a4-64280205315e', '2026-07-08',
  'ebad8a87-046c-405d-8a5f-1d89c6462017', null,
  'male',
  array['in_person']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('4848e97b-3914-42c7-b1a4-64280205315e', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4848e97b-3914-42c7-b1a4-64280205315e', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ec87b06e-079e-4126-be53-8e55f406980a', '2026-07-01',
  '15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', null,
  'female',
  array['phone']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('ec87b06e-079e-4126-be53-8e55f406980a', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ec87b06e-079e-4126-be53-8e55f406980a', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('ec87b06e-079e-4126-be53-8e55f406980a', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('ec87b06e-079e-4126-be53-8e55f406980a', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('133bccc9-9358-4477-8a17-c309be249b47', '2026-10-11',
  'f52132a1-7b60-46db-93ef-f3b3efe14275', null,
  'female',
  array['web']::public.channel[], true, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('133bccc9-9358-4477-8a17-c309be249b47', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('133bccc9-9358-4477-8a17-c309be249b47', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('78bc8deb-541c-4eb4-9961-89784b2f9793', '2026-10-17',
  null, 'Pío Candelaria Lebrón',
  'female',
  array['phone']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('78bc8deb-541c-4eb4-9961-89784b2f9793', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('78bc8deb-541c-4eb4-9961-89784b2f9793', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('78bc8deb-541c-4eb4-9961-89784b2f9793', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('78bc8deb-541c-4eb4-9961-89784b2f9793', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('456ff77c-0438-49a5-a798-8d761eec6ff8', '2026-04-17',
  '15c9dc36-6fc5-4e75-afea-9b7eacb3cefd', null,
  'female',
  array['phone']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('456ff77c-0438-49a5-a798-8d761eec6ff8', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('456ff77c-0438-49a5-a798-8d761eec6ff8', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('456ff77c-0438-49a5-a798-8d761eec6ff8', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1321ef08-61d2-4f73-994e-b74b5540a6ee', '2026-03-20',
  '78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', null,
  'female',
  array['phone']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('1321ef08-61d2-4f73-994e-b74b5540a6ee', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1321ef08-61d2-4f73-994e-b74b5540a6ee', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('1321ef08-61d2-4f73-994e-b74b5540a6ee', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', '2026-08-25',
  'f4c5539b-4a95-419b-9291-dfe0a270c62a', null,
  'female',
  array['in_person']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2c036c65-efe3-42b7-a03f-d97c5d906f56', '2026-02-23',
  'c32d63db-e696-4b25-aa4f-9d14ff1553ee', null,
  'female',
  array['web']::public.channel[], true, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('2c036c65-efe3-42b7-a03f-d97c5d906f56', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2c036c65-efe3-42b7-a03f-d97c5d906f56', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_tags (record_id, tag_id) values ('2c036c65-efe3-42b7-a03f-d97c5d906f56', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1031fdeb-4c23-41e9-83f8-7477ba67a8a1', '2026-11-26',
  '7cd1f9bf-26c2-43f1-9994-f3385ac17c3c', null,
  'female',
  array['phone']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('1031fdeb-4c23-41e9-83f8-7477ba67a8a1', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1031fdeb-4c23-41e9-83f8-7477ba67a8a1', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('1031fdeb-4c23-41e9-83f8-7477ba67a8a1', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('91ebe046-205f-4452-a480-4005887de6ae', '2026-06-04',
  'ebd3a4be-9d28-4102-bbcf-0b052172f72e', null,
  'female',
  array['web']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('91ebe046-205f-4452-a480-4005887de6ae', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('91ebe046-205f-4452-a480-4005887de6ae', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('91ebe046-205f-4452-a480-4005887de6ae', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('e5b32535-2320-4fb2-a1a4-74efadfb2bb4', '2026-06-02',
  '7ef3d61f-6519-4a84-b14e-6512089862e8', null,
  'female',
  array['in_person']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('e5b32535-2320-4fb2-a1a4-74efadfb2bb4', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('e5b32535-2320-4fb2-a1a4-74efadfb2bb4', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('e5b32535-2320-4fb2-a1a4-74efadfb2bb4', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8297cc29-d6f1-4c80-954b-9879ed3329d0', '2026-05-20',
  null, 'Ana Luisa Murillo Esquivel',
  'female',
  array['email']::public.channel[], false, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('8297cc29-d6f1-4c80-954b-9879ed3329d0', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8297cc29-d6f1-4c80-954b-9879ed3329d0', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('8297cc29-d6f1-4c80-954b-9879ed3329d0', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('fae44d66-acb0-4ecd-a91e-c295b921d35e', '2026-05-23',
  'b9dfef2b-0aa2-4f8a-8704-070ac1382ccb', null,
  'male',
  array['phone']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('fae44d66-acb0-4ecd-a91e-c295b921d35e', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('fae44d66-acb0-4ecd-a91e-c295b921d35e', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('fae44d66-acb0-4ecd-a91e-c295b921d35e', '23729148-9a0c-441b-b355-41e8e9dd04d8');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4670370e-7a88-47a2-b36f-4dedb39b7391', '2026-10-29',
  null, 'Lucía Terrazas Colón',
  'male',
  array['web']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('4670370e-7a88-47a2-b36f-4dedb39b7391', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4670370e-7a88-47a2-b36f-4dedb39b7391', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('4670370e-7a88-47a2-b36f-4dedb39b7391', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('42c8116c-3f95-4799-b33f-58b7db1b8030', '2026-01-24',
  'cfe1d546-4472-4085-868f-d6bfa935c39c', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('42c8116c-3f95-4799-b33f-58b7db1b8030', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('42c8116c-3f95-4799-b33f-58b7db1b8030', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('04496d17-c241-48fc-86d1-9eeed0769f31', '2026-07-17',
  'e92860cf-ff0c-4b4e-8ce3-73d063e577d5', null,
  'female',
  array['in_person']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('04496d17-c241-48fc-86d1-9eeed0769f31', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('04496d17-c241-48fc-86d1-9eeed0769f31', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('04496d17-c241-48fc-86d1-9eeed0769f31', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('72cf7ed8-65ac-4e4e-b3c4-686e445540e6', '2026-06-25',
  null, 'Marcos Chacón Saldivar',
  'female',
  array['in_person']::public.channel[], true, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('72cf7ed8-65ac-4e4e-b3c4-686e445540e6', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('72cf7ed8-65ac-4e4e-b3c4-686e445540e6', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('72cf7ed8-65ac-4e4e-b3c4-686e445540e6', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('84e34a68-a339-4422-8f13-6cd221b44701', '2026-05-15',
  'd9080219-14ce-4615-bbc2-24b1dba1ab8c', null,
  'female',
  array['phone']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('84e34a68-a339-4422-8f13-6cd221b44701', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('84e34a68-a339-4422-8f13-6cd221b44701', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('84e34a68-a339-4422-8f13-6cd221b44701', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8f5a6b0c-be9b-4d4a-845c-6f44eec51239', '2026-05-30',
  'c32d63db-e696-4b25-aa4f-9d14ff1553ee', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('8f5a6b0c-be9b-4d4a-845c-6f44eec51239', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8f5a6b0c-be9b-4d4a-845c-6f44eec51239', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('a603e622-4b79-449e-a726-c63814b49844', '2026-06-11',
  'ce27e676-cb58-4b01-9a29-ebfbb95ebeab', null,
  'male',
  array['phone']::public.channel[], true, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('a603e622-4b79-449e-a726-c63814b49844', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('a603e622-4b79-449e-a726-c63814b49844', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('a603e622-4b79-449e-a726-c63814b49844', '23729148-9a0c-441b-b355-41e8e9dd04d8');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('5e8b1314-5c49-47e9-a589-2f958222c409', '2026-07-19',
  '7ef3d61f-6519-4a84-b14e-6512089862e8', null,
  'female',
  array['web']::public.channel[], false, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('5e8b1314-5c49-47e9-a589-2f958222c409', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('5e8b1314-5c49-47e9-a589-2f958222c409', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('5e8b1314-5c49-47e9-a589-2f958222c409', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('945c8af5-d900-48e9-9258-35b4ed7da86e', '2026-02-22',
  'cfe1d546-4472-4085-868f-d6bfa935c39c', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('945c8af5-d900-48e9-9258-35b4ed7da86e', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('945c8af5-d900-48e9-9258-35b4ed7da86e', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('945c8af5-d900-48e9-9258-35b4ed7da86e', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', '2026-06-05',
  null, 'Benito Enríquez Toledo',
  'female',
  array['phone']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', '1b5836db-2618-4a10-8c66-dd2938fa8c7a');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('43833da1-9f53-4b64-8b7f-ba278b7be514', '2026-11-17',
  'f4c5539b-4a95-419b-9291-dfe0a270c62a', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('43833da1-9f53-4b64-8b7f-ba278b7be514', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('43833da1-9f53-4b64-8b7f-ba278b7be514', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('43833da1-9f53-4b64-8b7f-ba278b7be514', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');

truncate public.audit_log;

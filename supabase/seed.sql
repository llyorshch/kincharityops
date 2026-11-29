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
update public.profiles set role = 'admin', can_manage_accounting = false where id = '6dc79c14-e182-48cf-98fa-030a904c9b13';
insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('00000000-0000-0000-0000-000000000000', '6ca67a66-cd49-4cd9-8bb9-dbb09daf0394', 'authenticated', 'authenticated', 'restricted@demo.example',
  extensions.crypt('demo-password', extensions.gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', '{"full_name":"Demo Restricted"}'::jsonb, now(), now(), '', '', '', '');
insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
values (gen_random_uuid(), '6ca67a66-cd49-4cd9-8bb9-dbb09daf0394', '6ca67a66-cd49-4cd9-8bb9-dbb09daf0394', '{"sub":"6ca67a66-cd49-4cd9-8bb9-dbb09daf0394","email":"restricted@demo.example"}'::jsonb, 'email', now(), now(), now());
update public.profiles set role = 'restricted', can_manage_accounting = false where id = '6ca67a66-cd49-4cd9-8bb9-dbb09daf0394';
insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('00000000-0000-0000-0000-000000000000', 'feeb3bfe-ef99-42a1-899f-912600c0ff32', 'authenticated', 'authenticated', 'general@demo.example',
  extensions.crypt('demo-password', extensions.gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', '{"full_name":"Demo General"}'::jsonb, now(), now(), '', '', '', '');
insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
values (gen_random_uuid(), 'feeb3bfe-ef99-42a1-899f-912600c0ff32', 'feeb3bfe-ef99-42a1-899f-912600c0ff32', '{"sub":"feeb3bfe-ef99-42a1-899f-912600c0ff32","email":"general@demo.example"}'::jsonb, 'email', now(), now(), now());
update public.profiles set role = 'general', can_manage_accounting = false where id = 'feeb3bfe-ef99-42a1-899f-912600c0ff32';
insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('00000000-0000-0000-0000-000000000000', '86065825-1a24-4911-92b4-15cfe73415eb', 'authenticated', 'authenticated', 'accounting@demo.example',
  extensions.crypt('demo-password', extensions.gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', '{"full_name":"Demo Accounting"}'::jsonb, now(), now(), '', '', '', '');
insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
values (gen_random_uuid(), '86065825-1a24-4911-92b4-15cfe73415eb', '86065825-1a24-4911-92b4-15cfe73415eb', '{"sub":"86065825-1a24-4911-92b4-15cfe73415eb","email":"accounting@demo.example"}'::jsonb, 'email', now(), now(), now());
update public.profiles set role = 'general', can_manage_accounting = true where id = '86065825-1a24-4911-92b4-15cfe73415eb';
insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at, confirmation_token, recovery_token,
  email_change_token_new, email_change)
values ('00000000-0000-0000-0000-000000000000', '9db52bec-0a21-44b8-b5e7-bef62f66d632', 'authenticated', 'authenticated', 'pending@demo.example',
  extensions.crypt('demo-password', extensions.gen_salt('bf')), now(),
  '{"provider":"email","providers":["email"]}', '{"full_name":"Demo Pending"}'::jsonb, now(), now(), '', '', '', '');
insert into auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
values (gen_random_uuid(), '9db52bec-0a21-44b8-b5e7-bef62f66d632', '9db52bec-0a21-44b8-b5e7-bef62f66d632', '{"sub":"9db52bec-0a21-44b8-b5e7-bef62f66d632","email":"pending@demo.example"}'::jsonb, 'email', now(), now(), now());
update public.profiles set role = 'pending', can_manage_accounting = false where id = '9db52bec-0a21-44b8-b5e7-bef62f66d632';

update public.instance_flags set receipt_uploads_enabled = false;
update public.instance_settings set default_locale = 'en', membership_fee_amount = 25, membership_fee_months = 12,
  short_name = 'Demo Families', legal_name = 'Demo Families Association (fictitious)', tax_id = 'G00000000',
  contact_email = 'info@demo.example',
  bank_details = 'Account holder: Demo Families Association
Bank: Example Bank (fictitious)
IBAN: XX00 0000 0000 0000 0000 0000
Bizum: not available in the demo',
  retention_contact_months = 12, retention_member_years = 6, privacy_policy_version = 'v1',
  privacy_policy = '{"en":"Demo Families Association (fictitious) is the data controller for the personal data of its members and of the people who contact it.\n\nPurpose: managing membership, membership fees and the support provided to families. Legal basis: the membership relationship and, for special categories of data, your explicit consent.\n\nYour data is only accessible to authorised staff of the association and is never sold or shared for marketing purposes. It is stored in the European Union.\n\nRetention: requests that do not result in membership are deleted after 12 months; member data is anonymised 6 years after leaving, except accounting records required by law.\n\nYou can exercise your rights of access, rectification, erasure, restriction, portability and objection by writing to info@demo.example. You may also lodge a complaint with your data protection authority.\n\nThis is a sample notice for a fictitious organisation.","es":"Demo Families Association (ficticia) es la responsable del tratamiento de los datos personales de sus asociados y de las personas que contactan con ella.\n\nFinalidad: gestionar las altas, las cuotas y la atención a las familias. Base jurídica: la relación asociativa y, para las categorías especiales de datos, tu consentimiento explícito.\n\nTus datos solo son accesibles para el personal autorizado de la asociación y nunca se venden ni se ceden con fines comerciales. Se almacenan en la Unión Europea.\n\nConservación: las solicitudes que no terminan en alta se eliminan a los 12 meses; los datos de los asociados se anonimizan 6 años después de la baja, salvo los registros contables exigidos por ley.\n\nPuedes ejercer tus derechos de acceso, rectificación, supresión, limitación, portabilidad y oposición escribiendo a info@demo.example. También puedes reclamar ante la autoridad de protección de datos.\n\nEste es un texto de ejemplo de una organización ficticia.","ca-valencia":"Demo Families Association (fictícia) és la responsable del tractament de les dades personals dels seus associats i de les persones que hi contacten.\n\nFinalitat: gestionar les altes, les quotes i l’atenció a les famílies. Base jurídica: la relació associativa i, per a les categories especials de dades, el teu consentiment explícit.\n\nLes teues dades només són accessibles per al personal autoritzat de l''associació i mai no es venen ni es cedixen amb finalitats comercials. S''emmagatzemen en la Unió Europea.\n\nConservació: les sol·licituds que no acaben en alta s''eliminen als 12 mesos; les dades dels associats s''anonimitzen 6 anys després de la baixa, excepte els registres comptables exigits per llei.\n\nPots exercir els teus drets d''accés, rectificació, supressió, limitació, portabilitat i oposició escrivint a info@demo.example. També pots reclamar davant de l''autoritat de protecció de dades.\n\nEste és un text d''exemple d''una organització fictícia."}'::jsonb;
insert into public.regions (id, code, name) values ('3346f9f7-927b-44fd-8890-c00d2ae891c8', 'north', '{"en":"Northern District","es":"Distrito Norte","ca-valencia":"Districte Nord"}'::jsonb);
insert into public.regions (id, code, name) values ('7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'central', '{"en":"Central District","es":"Distrito Centro","ca-valencia":"Districte Centre"}'::jsonb);
insert into public.regions (id, code, name) values ('d6f51486-5124-44b2-9b87-03e3e0a30fc6', 'south', '{"en":"Southern District","es":"Distrito Sur","ca-valencia":"Districte Sud"}'::jsonb);
insert into public.special_zones (id, code, name, description) values ('c2d1e0ae-90b5-4113-840c-a709d8a4c196', 'emergency', '{"en":"Emergency-affected area","es":"Zona afectada por emergencia","ca-valencia":"Zona afectada per emergència"}'::jsonb, '{"en":"Families living in an area affected by a natural disaster.","es":"Familias que viven en una zona afectada por una catástrofe natural.","ca-valencia":"Famílies que viuen en una zona afectada per una catàstrofe natural."}'::jsonb);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('a3cfff14-d62b-4568-a27d-27e0d0871b8d', 'A', '{"en":"Economic hardship","es":"Dificultad económica","ca-valencia":"Dificultat econòmica"}'::jsonb, '#FFF2CC', false, 0);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('4420b045-e331-43bc-921b-b93dd8f39006', 'B', '{"en":"Housing","es":"Vivienda","ca-valencia":"Habitatge"}'::jsonb, '#DDEBF7', false, 1);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('c74430f8-f07b-4017-96a0-e2d89c6c3783', 'C', '{"en":"Employment and training","es":"Empleo y formación","ca-valencia":"Ocupació i formació"}'::jsonb, '#E2EFDA', false, 2);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('1c42c041-07a5-4875-8633-53bf26ddbd5c', 'D', '{"en":"Education and childcare","es":"Educación y conciliación","ca-valencia":"Educació i conciliació"}'::jsonb, '#FCE4D6', false, 3);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('cbf54daf-7c8f-4984-98fe-345caaf17c0b', 'E', '{"en":"Legal advice","es":"Asesoría legal","ca-valencia":"Assessoria legal"}'::jsonb, '#EDEDED', false, 4);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('cd0172dc-7dbd-4579-937c-66c4eaa1b0b5', 'F', '{"en":"Health and care needs","es":"Salud y cuidados","ca-valencia":"Salut i cures"}'::jsonb, '#F4CCCC', true, 5);
insert into public.tags (id, code, name, color, is_sensitive, sort_order) values ('20cc3688-2410-4982-839e-f209556c065c', 'G', '{"en":"Violence and protection","es":"Violencia y protección","ca-valencia":"Violència i protecció"}'::jsonb, '#F4CCCC', true, 6);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('b940d18e-0cce-40c9-819f-5c9bf536b353', 'Ayuntamiento de Vigo', 'city_council', 'Vigo', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', array['+34 600 018 430'],
  array['info.1@example.org'], 'https://org1.example.org', 'Masía Jacobo Sierra Pichardo 12');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('b940d18e-0cce-40c9-819f-5c9bf536b353', 'Adriana Alicea Armenta', 'Administrador de Operaciones Senior', array['+34 600 072 873'], array['adriana.alicea.armenta74@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('a0dc657f-73c1-46d2-b140-656c787a746a', 'Servicios Sociales Chiclana de la Frontera', 'social_services', 'Chiclana de la Frontera', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', array['+34 600 087 710'],
  array['info.2@example.org'], 'https://org2.example.org', 'Poblado Salvador 50');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('a0dc657f-73c1-46d2-b140-656c787a746a', 'Micaela Olmos Romo', 'Productor de Seguro Senior', array['+34 600 026 517'], array['micaela.olmos.romo10@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('a0dc657f-73c1-46d2-b140-656c787a746a', 'Vicente Vaca Amador', 'Técnico de Factores Dinánmico', array['+34 600 079 543'], array['vicente.vaca.amador14@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('729ef82e-5308-456e-a3ef-1471551b20d4', 'Asociación Hogar Abierto de Zaragoza', 'association', 'Zaragoza', '3346f9f7-927b-44fd-8890-c00d2ae891c8', array['+34 600 025 167'],
  array['info.3@example.org'], 'https://org3.example.org', 'Caserio Luisa Terán Peña, 10');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('729ef82e-5308-456e-a3ef-1471551b20d4', 'Marcos Tafoya Chapa', 'Ejecutivo de Interacciones International', array['+34 600 095 665'], array['marcos.tafoya.chapa72@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('729ef82e-5308-456e-a3ef-1471551b20d4', 'Carmen Mares Dávila', 'Técnico de Intranet Interno', array['+34 600 033 249'], array['carmen.mares.davila78@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('693f2e16-9359-4c82-a347-9ec16000069c', 'Robledo Jáquez Leal Collazo Hermanos', 'partner_company', 'Santander', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', array['+34 600 058 788'],
  array['info.4@example.org'], 'https://org4.example.org', 'Paseo Roser Gallardo Castañeda, 98');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('693f2e16-9359-4c82-a347-9ec16000069c', 'Florencia de Anda Fernández', 'Planificador de Operaciones Interno', array['+34 600 026 315'], array['florencia.de.anda.fernandez1@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('cfed36f9-da29-436b-b30d-496063a1b118', 'Consejería de Librería', 'regional_government', 'Irún', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', array['+34 600 071 926'],
  array['info.5@example.org'], 'https://org5.example.org', 'Jardines Ariadna Valentín Cabán, 91');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('cfed36f9-da29-436b-b30d-496063a1b118', 'Alfredo Armijo Corona', 'Director de Identidad Heredado', array['+34 600 094 747'], array['alfredo.armijo.corona85@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('cfed36f9-da29-436b-b30d-496063a1b118', 'Leticia Ochoa Delgado', 'Especialista de Factores Jefe', array['+34 600 048 871'], array['leticia.ochoa.delgado23@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('06bcb7a5-2187-4961-b737-ad37a8554b0d', 'Ayuntamiento de Cáceres', 'city_council', 'Cáceres', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', array['+34 600 010 797'],
  array['info.6@example.org'], 'https://org6.example.org', 'Parcela Ramón Lozada Meza 55');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('06bcb7a5-2187-4961-b737-ad37a8554b0d', 'Benito Solorzano Benavídez', 'Arquitecto de Marca Senior', array['+34 600 061 437'], array['benito.solorzano.benavidez59@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('144ac55f-8acb-41eb-bf12-d6c8856c978e', 'Servicios Sociales Mijas', 'social_services', 'Mijas', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', array['+34 600 074 515'],
  array['info.7@example.org'], 'https://org7.example.org', 'Lado José Bonilla Raya 97');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('144ac55f-8acb-41eb-bf12-d6c8856c978e', 'Patricio Benavídez Tejeda', 'Representante de Aplicaciones Futuro', array['+34 600 028 289'], array['patricio.benavidez.tejeda82@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('144ac55f-8acb-41eb-bf12-d6c8856c978e', 'Jordi Caldera Partida', 'Agente de Mercados Producto', array['+34 600 000 628'], array['jordi.caldera.partida92@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('5168c8df-1cea-42aa-853f-7149888dec29', 'Asociación Infancia y Familia de Marbella', 'association', 'Marbella', '3346f9f7-927b-44fd-8890-c00d2ae891c8', array['+34 600 036 940'],
  array['info.8@example.org'], 'https://org8.example.org', 'Extrarradio Ester Ureña Hernández 2');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('5168c8df-1cea-42aa-853f-7149888dec29', 'Carlos Rascón Carrasquillo', 'Ejecutivo de Tácticas Adelante', array['+34 600 073 256'], array['carlos.rascon.carrasquillo49@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('5168c8df-1cea-42aa-853f-7149888dec29', 'Lola Cordero Zarate', 'Supervisor de Tácticas Humano', array['+34 600 002 051'], array['lola.cordero.zarate72@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('fd2202a9-0864-4ef2-936e-106d5b410722', 'Arredondo Benavides y Cardona Quezada', 'partner_company', 'Sabadell', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', array['+34 600 059 052'],
  array['info.9@example.org'], 'https://org9.example.org', 'Barrio Tomás Otero Cavazos, 5');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('fd2202a9-0864-4ef2-936e-106d5b410722', 'Marco Antonio Juárez Olvera', 'Administrador de Datos Director', array['+34 600 037 019'], array['marco.antonio.juarez.olvera4@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('fd2202a9-0864-4ef2-936e-106d5b410722', 'Miguel Concepción Alcaraz', 'Representante de Implementación Distrito', array['+34 600 092 629'], array['miguel.concepcion.alcaraz52@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('dd180487-01e7-4b20-8673-da6bb8a8d731', 'Consejería de Bebes', 'regional_government', 'Jerez de la Frontera', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', array['+34 600 048 091'],
  array['info.10@example.org'], 'https://org10.example.org', 'Muelle Tomás, 4');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('dd180487-01e7-4b20-8673-da6bb8a8d731', 'Laura Raya Malave', 'Asociado de Intranet Heredado', array['+34 600 085 412'], array['laura.raya.malave7@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('dd180487-01e7-4b20-8673-da6bb8a8d731', 'Joaquín Negrete Crespo', 'Relacciones de Infraestructura Corporativo', array['+34 600 053 156'], array['joaquin.negrete.crespo87@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('48b35795-65b3-4b3c-a609-7d40e91210a8', 'Ayuntamiento de Inca', 'city_council', 'Inca', '3346f9f7-927b-44fd-8890-c00d2ae891c8', array['+34 600 072 284'],
  array['info.11@example.org'], 'https://org11.example.org', 'Avenida Alejandro Ordóñez Niño s/n.');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('48b35795-65b3-4b3c-a609-7d40e91210a8', 'Catalina Gallardo Calderón', 'Oficial de Mobilidad Dinánmico', array['+34 600 087 331'], array['catalina.gallardo.calderon39@example.org']);
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('48b35795-65b3-4b3c-a609-7d40e91210a8', 'Federico Acevedo Hurtado', 'Supervisor de Optimización Gerente', array['+34 600 092 216'], array['federico.acevedo.hurtado15@example.org']);
insert into public.organizations (id, name, type, municipality, region_id, phones, emails, website, address)
values ('26351b58-36db-4261-a8a1-0c66dd2938fa', 'Servicios Sociales Santander', 'social_services', 'Santander', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', array['+34 600 062 124'],
  array['info.12@example.org'], 'https://org12.example.org', 'Pasaje Diana, 66');
insert into public.organization_contacts (organization_id, full_name, position, phones, emails)
values ('26351b58-36db-4261-a8a1-0c66dd2938fa', 'Francisco Carrasquillo Espinal', 'Director de Paradigma Senior', array['+34 600 095 958'], array['francisco.carrasquillo.espinal82@example.org']);
insert into public.referral_bodies (id, name, organization_id) values ('4d8cc28f-2bed-4157-8040-c52089ac9fcc', '{"en":"Social services","es":"Servicios sociales","ca-valencia":"Serveis socials"}'::jsonb, 'b940d18e-0cce-40c9-819f-5c9bf536b353');
insert into public.referral_bodies (id, name, organization_id) values ('2d6e2a3c-0ac7-4b97-aed2-058e3825b5ab', '{"en":"Employment office","es":"Oficina de empleo","ca-valencia":"Oficina d''ocupació"}'::jsonb, 'a0dc657f-73c1-46d2-b140-656c787a746a');
insert into public.referral_bodies (id, name, organization_id) values ('fc076d3f-0381-4764-bff5-5332f86c6b97', '{"en":"Education department","es":"Departamento de educación","ca-valencia":"Departament d''educació"}'::jsonb, '729ef82e-5308-456e-a3ef-1471551b20d4');
insert into public.referral_bodies (id, name, organization_id) values ('0e37a8cb-483b-4fc8-920d-959cc6b39f47', '{"en":"Legal aid","es":"Asistencia jurídica","ca-valencia":"Assistència jurídica"}'::jsonb, '693f2e16-9359-4c82-a347-9ec16000069c');

insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('15d41d40-b0c6-4a04-889d-0488bc82d62a', '2026-01-06', 'Carla Fernández Alanis Ybarra Núñez', 'carla.fernandez.alanis.ybarra.nunez57@example.org', '+34 600 051 406', 'whatsapp',
  true, 'email', 'contacted',
  '2026-01-06', '2026-01-06', '2026-01-06');
insert into public.contact_private (contact_id, message) values ('15d41d40-b0c6-4a04-889d-0488bc82d62a', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('39b41e56-9f0e-4756-8e4d-3b8fcd48932d', '2026-01-25', 'Carla', 'Fernández Alanis Ybarra Núñez', 'carla.fernandez.alanis.ybarra.nunez57@example.org', '+34 600 051 406', '73443',
  'Sanlúcar de Barrameda', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'whatsapp', 'left',
  null, '15d41d40-b0c6-4a04-889d-0488bc82d62a', '2026-01-25', true, now(), 'v1',
  false, '2026-11-29');
update public.contacts set member_id = '39b41e56-9f0e-4756-8e4d-3b8fcd48932d', status = 'converted' where id = '15d41d40-b0c6-4a04-889d-0488bc82d62a';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('39b41e56-9f0e-4756-8e4d-3b8fcd48932d', 'Explanada Javier Lovato Cantú 1', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('39b41e56-9f0e-4756-8e4d-3b8fcd48932d', 'child', 2018);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('39b41e56-9f0e-4756-8e4d-3b8fcd48932d', '2026-02-02', 25, 'bank_transfer',
  '2026-01-25', '2027-01-25', null);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('01583521-e21f-4666-986d-5d7d6cd37520', '2026-09-09', 'Jennifer Ceballos Reynoso Serna Montéz', 'jennifer.ceballos.reynoso.serna.montez84@example.org', '+34 600 074 260', 'in_person',
  true, 'email', 'contacted',
  '2026-09-09', '2026-09-09', '2026-09-09');
insert into public.contact_private (contact_id, message) values ('01583521-e21f-4666-986d-5d7d6cd37520', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('8f592115-4274-43f7-b067-334876c5f5b4', '2026-09-25', 'Jennifer', 'Ceballos Reynoso Serna Montéz', 'jennifer.ceballos.reynoso.serna.montez84@example.org', '+34 600 074 260', '87326',
  'Barcelona', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'in_person', 'pending_payment',
  null, '01583521-e21f-4666-986d-5d7d6cd37520', '2026-09-25', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '8f592115-4274-43f7-b067-334876c5f5b4', status = 'converted' where id = '01583521-e21f-4666-986d-5d7d6cd37520';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('8f592115-4274-43f7-b067-334876c5f5b4', 'Jardines Gilberto s/n.', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('8f592115-4274-43f7-b067-334876c5f5b4', 'child', 2014);
insert into public.family_members (member_id, relationship, birth_year) values ('8f592115-4274-43f7-b067-334876c5f5b4', 'child', 2020);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('43bbb17b-f9fb-4696-9dd6-27ee060a628e', '2026-07-06', 'Carlota Urrutia Manzanares Nieves Soto', 'carlota.urrutia.manzanares.nieves.soto25@example.org', '+34 600 025 825', 'web',
  true, 'email', 'contacted',
  '2026-07-06', '2026-07-06', '2026-07-06');
insert into public.contact_private (contact_id, message) values ('43bbb17b-f9fb-4696-9dd6-27ee060a628e', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('1b800083-be4d-4869-a810-c0cc84fd5cd7', '2026-07-15', 'Carlota', 'Urrutia Manzanares Nieves Soto', 'carlota.urrutia.manzanares.nieves.soto25@example.org', '+34 600 025 825', '02140',
  'Santander', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'web', 'active',
  null, '43bbb17b-f9fb-4696-9dd6-27ee060a628e', '2026-07-15', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '1b800083-be4d-4869-a810-c0cc84fd5cd7', status = 'converted' where id = '43bbb17b-f9fb-4696-9dd6-27ee060a628e';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('1b800083-be4d-4869-a810-c0cc84fd5cd7', 'Plaza María Cristina Salas Zarate 54', false, 'in_progress', true);
insert into public.family_members (member_id, relationship, birth_year) values ('1b800083-be4d-4869-a810-c0cc84fd5cd7', 'child', 2021);
insert into public.family_members (member_id, relationship, birth_year) values ('1b800083-be4d-4869-a810-c0cc84fd5cd7', 'child', 2020);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('1b800083-be4d-4869-a810-c0cc84fd5cd7', '2026-07-22', 25, 'cash',
  '2026-07-15', '2027-07-15', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('1b800083-be4d-4869-a810-c0cc84fd5cd7', '2026-07-15', '2027-07-15');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('ba87bf41-53b7-473f-a69f-3b30aea0186b', '2025-06-10', 'Margarita Salcedo Salcedo Molina Rico', 'margarita.salcedo.salcedo.molina.rico77@example.org', '+34 600 077 970', 'in_person',
  true, 'email', 'contacted',
  '2025-06-10', '2025-06-10', '2025-06-10');
insert into public.contact_private (contact_id, message) values ('ba87bf41-53b7-473f-a69f-3b30aea0186b', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('87151985-78a5-4270-98a6-93ceabf2c5a2', '2025-06-24', 'Margarita', 'Salcedo Salcedo Molina Rico', 'margarita.salcedo.salcedo.molina.rico77@example.org', '+34 600 077 970', '29339',
  'Murcia', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'in_person', 'active',
  null, 'ba87bf41-53b7-473f-a69f-3b30aea0186b', '2025-06-24', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '87151985-78a5-4270-98a6-93ceabf2c5a2', status = 'converted' where id = 'ba87bf41-53b7-473f-a69f-3b30aea0186b';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('87151985-78a5-4270-98a6-93ceabf2c5a2', 'Jardines Sergio Pichardo Roldán 2', false, 'in_progress', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('87151985-78a5-4270-98a6-93ceabf2c5a2', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.family_members (member_id, relationship, birth_year) values ('87151985-78a5-4270-98a6-93ceabf2c5a2', 'child', 2020);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('87151985-78a5-4270-98a6-93ceabf2c5a2', '2025-07-03', 25, 'cash',
  '2025-06-24', '2026-06-24', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('87151985-78a5-4270-98a6-93ceabf2c5a2', '2025-06-24', '2027-06-24');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('65924d37-934b-4ddc-b1c7-0363bcc8ee84', '2025-02-03', 'Rosalia Gracia Sauceda Carrión Guevara', 'rosalia.gracia.sauceda.carrion.guevara42@example.org', '+34 600 087 806', 'web',
  true, 'email', 'contacted',
  '2025-02-03', '2025-02-03', '2025-02-03');
insert into public.contact_private (contact_id, message) values ('65924d37-934b-4ddc-b1c7-0363bcc8ee84', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('6c21664d-fc1e-45f4-bf67-15c00addf791', '2025-02-21', 'Rosalia', 'Gracia Sauceda Carrión Guevara', 'rosalia.gracia.sauceda.carrion.guevara42@example.org', '+34 600 087 806', '64220',
  'San Sebastián', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'web', 'active',
  null, '65924d37-934b-4ddc-b1c7-0363bcc8ee84', '2025-02-21', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '6c21664d-fc1e-45f4-bf67-15c00addf791', status = 'converted' where id = '65924d37-934b-4ddc-b1c7-0363bcc8ee84';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('6c21664d-fc1e-45f4-bf67-15c00addf791', 'Salida Caridad, 62', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('6c21664d-fc1e-45f4-bf67-15c00addf791', 'child', 2020);
insert into public.family_members (member_id, relationship, birth_year) values ('6c21664d-fc1e-45f4-bf67-15c00addf791', 'child', 2018);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('6c21664d-fc1e-45f4-bf67-15c00addf791', '2025-02-24', 25, 'cash',
  '2025-02-21', '2026-02-21', null);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('6c21664d-fc1e-45f4-bf67-15c00addf791', '2026-03-03', 25, 'cash',
  '2026-02-21', '2027-02-21', 'Renewal');
insert into public.member_cards (member_id, issued_on, expires_on) values ('6c21664d-fc1e-45f4-bf67-15c00addf791', '2025-02-21', '2027-02-21');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('eea7813f-1f84-4338-9e37-efa2773c959b', '2026-08-08', 'Elsa Maldonado Terrazas Pabón Delacrúz', 'elsa.maldonado.terrazas.pabon.delacruz5@example.org', '+34 600 021 415', 'phone',
  true, 'email', 'contacted',
  '2026-08-08', '2026-08-08', '2026-08-08');
insert into public.contact_private (contact_id, message) values ('eea7813f-1f84-4338-9e37-efa2773c959b', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('23cade06-564f-46d9-8057-2fd8c8066ce5', '2026-08-24', 'Elsa', 'Maldonado Terrazas Pabón Delacrúz', 'elsa.maldonado.terrazas.pabon.delacruz5@example.org', '+34 600 021 415', '62938',
  'San Sebastían de los Reyes', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'phone', 'issue',
  'Possible duplicate: missing ID document', 'eea7813f-1f84-4338-9e37-efa2773c959b', '2026-08-24', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '23cade06-564f-46d9-8057-2fd8c8066ce5', status = 'converted' where id = 'eea7813f-1f84-4338-9e37-efa2773c959b';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('23cade06-564f-46d9-8057-2fd8c8066ce5', 'Rampa Benito 99', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('23cade06-564f-46d9-8057-2fd8c8066ce5', 'child', 2011);
insert into public.family_members (member_id, relationship, birth_year) values ('23cade06-564f-46d9-8057-2fd8c8066ce5', 'child', 2024);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('c49fb6b4-9ac3-43f3-b409-26de66e4aadc', '2026-04-18', 'Elsa Orta Aranda Urrutia Rentería', 'elsa.orta.aranda.urrutia.renteria52@example.org', '+34 600 065 402', 'whatsapp',
  true, 'email', 'contacted',
  '2026-04-18', '2026-04-18', '2026-04-18');
insert into public.contact_private (contact_id, message) values ('c49fb6b4-9ac3-43f3-b409-26de66e4aadc', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('c05da5f1-d89c-4646-a201-72af934f1cc3', '2026-05-05', 'Elsa', 'Orta Aranda Urrutia Rentería', 'elsa.orta.aranda.urrutia.renteria52@example.org', '+34 600 065 402', '71772',
  'Murcia', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'whatsapp', 'pending_payment',
  null, 'c49fb6b4-9ac3-43f3-b409-26de66e4aadc', '2026-05-05', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'c05da5f1-d89c-4646-a201-72af934f1cc3', status = 'converted' where id = 'c49fb6b4-9ac3-43f3-b409-26de66e4aadc';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('c05da5f1-d89c-4646-a201-72af934f1cc3', 'Puerta Jordi Iglesias Ramírez, 15', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('c05da5f1-d89c-4646-a201-72af934f1cc3', 'child', 2021);
insert into public.family_members (member_id, relationship, birth_year) values ('c05da5f1-d89c-4646-a201-72af934f1cc3', 'child', 2014);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('a962e819-3979-482c-a648-6dcab3748221', '2025-03-03', 'Débora Manzanares Soliz Ornelas Escalante', 'debora.manzanares.soliz.ornelas.escalante88@example.org', '+34 600 001 099', 'phone',
  true, 'email', 'contacted',
  '2025-03-03', '2025-03-03', '2025-03-03');
insert into public.contact_private (contact_id, message) values ('a962e819-3979-482c-a648-6dcab3748221', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', '2025-03-06', 'Débora', 'Manzanares Soliz Ornelas Escalante', 'debora.manzanares.soliz.ornelas.escalante88@example.org', '+34 600 001 099', '24196',
  'Baracaldo', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'active',
  null, 'a962e819-3979-482c-a648-6dcab3748221', '2025-03-06', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', status = 'converted' where id = 'a962e819-3979-482c-a648-6dcab3748221';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', 'Bajada Cristián Covarrubias Saiz, 23', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', 'child', 2024);
insert into public.family_members (member_id, relationship, birth_year) values ('18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', 'child', 2022);
insert into public.family_members (member_id, relationship, birth_year) values ('18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', 'child', 2014);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', '2025-03-15', 25, 'cash',
  '2025-03-06', '2026-03-06', null);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', '2026-03-12', 25, 'bank_transfer',
  '2026-03-06', '2027-03-06', 'Renewal');
insert into public.member_cards (member_id, issued_on, expires_on) values ('18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', '2025-03-06', '2027-03-06');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('386841fd-abae-4662-adf3-1749f2346d10', '2026-01-14', 'Rocío Acevedo Coronado Mota Ozuna', 'rocio.acevedo.coronado.mota.ozuna59@example.org', '+34 600 036 352', 'whatsapp',
  true, 'email', 'contacted',
  '2026-01-14', '2026-01-14', '2026-01-14');
insert into public.contact_private (contact_id, message) values ('386841fd-abae-4662-adf3-1749f2346d10', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('ef211224-b7a0-405c-bd67-e3fa77b2c168', '2026-01-29', 'Rocío', 'Acevedo Coronado Mota Ozuna', 'rocio.acevedo.coronado.mota.ozuna59@example.org', '+34 600 036 352', '90178',
  'Salamanca', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'whatsapp', 'issue',
  'Possible duplicate: missing ID document', '386841fd-abae-4662-adf3-1749f2346d10', '2026-01-29', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'ef211224-b7a0-405c-bd67-e3fa77b2c168', status = 'converted' where id = '386841fd-abae-4662-adf3-1749f2346d10';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('ef211224-b7a0-405c-bd67-e3fa77b2c168', 'Bajada Olivia Cantú Casarez, 5', false, 'none', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('ef211224-b7a0-405c-bd67-e3fa77b2c168', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.family_members (member_id, relationship, birth_year) values ('ef211224-b7a0-405c-bd67-e3fa77b2c168', 'child', 2008);
insert into public.family_members (member_id, relationship, birth_year) values ('ef211224-b7a0-405c-bd67-e3fa77b2c168', 'child', 2012);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('6d16bb8f-fa4e-4d53-9990-2e692bbb3728', '2026-06-26', 'Elsa Betancourt Lara Luna Godínez', 'elsa.betancourt.lara.luna.godinez33@example.org', '+34 600 057 016', 'in_person',
  true, 'email', 'contacted',
  '2026-06-26', '2026-06-26', '2026-06-26');
insert into public.contact_private (contact_id, message) values ('6d16bb8f-fa4e-4d53-9990-2e692bbb3728', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('9ebfbb95-ebea-4b61-b60c-eea9d29149d1', '2026-06-30', 'Elsa', 'Betancourt Lara Luna Godínez', 'elsa.betancourt.lara.luna.godinez33@example.org', '+34 600 057 016', '94899',
  'Logroño', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'in_person', 'active',
  null, '6d16bb8f-fa4e-4d53-9990-2e692bbb3728', '2026-06-30', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '9ebfbb95-ebea-4b61-b60c-eea9d29149d1', status = 'converted' where id = '6d16bb8f-fa4e-4d53-9990-2e692bbb3728';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('9ebfbb95-ebea-4b61-b60c-eea9d29149d1', 'Escalinata Ana Lucero Alicea s/n.', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('9ebfbb95-ebea-4b61-b60c-eea9d29149d1', 'child', 2011);
insert into public.family_members (member_id, relationship, birth_year) values ('9ebfbb95-ebea-4b61-b60c-eea9d29149d1', 'child', 2020);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('9ebfbb95-ebea-4b61-b60c-eea9d29149d1', '2026-07-03', 25, 'bizum',
  '2026-06-30', '2027-06-30', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('9ebfbb95-ebea-4b61-b60c-eea9d29149d1', '2026-06-30', '2027-06-30');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('fd3a2e14-2ee6-4cfc-9ff8-0102db2b2fbc', '2025-03-01', 'Anni Navarro Laboy Echevarría Aranda', 'anni.navarro.laboy.echevarria.aranda64@example.org', '+34 600 038 309', 'whatsapp',
  true, 'email', 'contacted',
  '2025-03-01', '2025-03-01', '2025-03-01');
insert into public.contact_private (contact_id, message) values ('fd3a2e14-2ee6-4cfc-9ff8-0102db2b2fbc', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('d09e232d-354c-4af4-a81d-f0f9f4321112', '2025-03-03', 'Anni', 'Navarro Laboy Echevarría Aranda', 'anni.navarro.laboy.echevarria.aranda64@example.org', '+34 600 038 309', '11883',
  'Majadahonda', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'whatsapp', 'active',
  null, 'fd3a2e14-2ee6-4cfc-9ff8-0102db2b2fbc', '2025-03-03', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'd09e232d-354c-4af4-a81d-f0f9f4321112', status = 'converted' where id = 'fd3a2e14-2ee6-4cfc-9ff8-0102db2b2fbc';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('d09e232d-354c-4af4-a81d-f0f9f4321112', 'Manzana Conchita, 8', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('d09e232d-354c-4af4-a81d-f0f9f4321112', 'child', 2020);
insert into public.family_members (member_id, relationship, birth_year) values ('d09e232d-354c-4af4-a81d-f0f9f4321112', 'child', 2021);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('d09e232d-354c-4af4-a81d-f0f9f4321112', '2025-03-09', 25, 'cash',
  '2025-03-03', '2026-03-03', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('d09e232d-354c-4af4-a81d-f0f9f4321112', '2025-03-03', '2027-03-03');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('04e5e099-aec6-489a-bbe7-9c04e0093d7e', '2026-04-17', 'María de los Ángeles Serrato Fajardo Zayas Moya', 'maria.de.los.angeles.serrato.fajardo.zayas.moya63@example.org', '+34 600 008 757', 'phone',
  true, 'email', 'contacted',
  '2026-04-17', '2026-04-17', '2026-04-17');
insert into public.contact_private (contact_id, message) values ('04e5e099-aec6-489a-bbe7-9c04e0093d7e', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('b5c370d3-645e-4ec9-aa18-a78b2be20336', '2026-04-28', 'María de los Ángeles', 'Serrato Fajardo Zayas Moya', 'maria.de.los.angeles.serrato.fajardo.zayas.moya63@example.org', '+34 600 008 757', '53544',
  'Orihuela', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'issue',
  'Possible duplicate: missing ID document', '04e5e099-aec6-489a-bbe7-9c04e0093d7e', '2026-04-28', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'b5c370d3-645e-4ec9-aa18-a78b2be20336', status = 'converted' where id = '04e5e099-aec6-489a-bbe7-9c04e0093d7e';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('b5c370d3-645e-4ec9-aa18-a78b2be20336', 'Bajada Joaquín, 9', false, 'general', true);
insert into public.family_members (member_id, relationship, birth_year) values ('b5c370d3-645e-4ec9-aa18-a78b2be20336', 'child', 2026);
insert into public.family_members (member_id, relationship, birth_year) values ('b5c370d3-645e-4ec9-aa18-a78b2be20336', 'child', 2011);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('888d2c3a-dffe-4a61-b7e6-98cfcf921a90', '2026-03-01', 'Margarita Riojas Calvillo Olivera Lugo', 'margarita.riojas.calvillo.olivera.lugo95@example.org', '+34 600 067 872', 'in_person',
  true, 'email', 'contacted',
  '2026-03-01', '2026-03-01', '2026-03-01');
insert into public.contact_private (contact_id, message) values ('888d2c3a-dffe-4a61-b7e6-98cfcf921a90', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('c88bf872-9e29-4018-8f43-af2a934f7cb4', '2026-03-06', 'Margarita', 'Riojas Calvillo Olivera Lugo', 'margarita.riojas.calvillo.olivera.lugo95@example.org', '+34 600 067 872', '67164',
  'Ferrol', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'in_person', 'pending_payment',
  null, '888d2c3a-dffe-4a61-b7e6-98cfcf921a90', '2026-03-06', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'c88bf872-9e29-4018-8f43-af2a934f7cb4', status = 'converted' where id = '888d2c3a-dffe-4a61-b7e6-98cfcf921a90';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('c88bf872-9e29-4018-8f43-af2a934f7cb4', 'Sector Florencia Mata Meléndez 3', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('c88bf872-9e29-4018-8f43-af2a934f7cb4', 'child', 2018);
insert into public.family_members (member_id, relationship, birth_year) values ('c88bf872-9e29-4018-8f43-af2a934f7cb4', 'child', 2018);
insert into public.family_members (member_id, relationship, birth_year) values ('c88bf872-9e29-4018-8f43-af2a934f7cb4', 'child', 2015);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('b8a6eeca-9464-42c7-992c-ec0e4059f4be', '2025-05-05', 'Daniela Casillas Rubio Urbina Moya', 'daniela.casillas.rubio.urbina.moya36@example.org', '+34 600 045 784', 'phone',
  true, 'email', 'contacted',
  '2025-05-05', '2025-05-05', '2025-05-05');
insert into public.contact_private (contact_id, message) values ('b8a6eeca-9464-42c7-992c-ec0e4059f4be', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('a73cfc5f-4bdc-4990-8427-4baa3cf0cf51', '2025-05-23', 'Daniela', 'Casillas Rubio Urbina Moya', 'daniela.casillas.rubio.urbina.moya36@example.org', '+34 600 045 784', '94606',
  'Santiago de Compostela', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'active',
  null, 'b8a6eeca-9464-42c7-992c-ec0e4059f4be', '2025-05-23', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'a73cfc5f-4bdc-4990-8427-4baa3cf0cf51', status = 'converted' where id = 'b8a6eeca-9464-42c7-992c-ec0e4059f4be';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('a73cfc5f-4bdc-4990-8427-4baa3cf0cf51', 'Apartamento José Eduardo Ávila Nieves, 8', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('a73cfc5f-4bdc-4990-8427-4baa3cf0cf51', 'child', 2023);
insert into public.family_members (member_id, relationship, birth_year) values ('a73cfc5f-4bdc-4990-8427-4baa3cf0cf51', 'child', 2024);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('a73cfc5f-4bdc-4990-8427-4baa3cf0cf51', '2025-06-01', 25, 'bank_transfer',
  '2025-05-23', '2026-05-23', null);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('a73cfc5f-4bdc-4990-8427-4baa3cf0cf51', '2026-06-02', 25, 'cash',
  '2026-05-23', '2027-05-23', 'Renewal');
insert into public.member_cards (member_id, issued_on, expires_on) values ('a73cfc5f-4bdc-4990-8427-4baa3cf0cf51', '2025-05-23', '2027-05-23');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('1eb250b3-f3b9-4644-9e25-3345621c481e', '2026-10-22', 'María del Carmen Ozuna Narváez Luevano Rivero', 'maria.del.carmen.ozuna.narvaez.luevano.rivero91@example.org', '+34 600 061 836', 'phone',
  true, 'email', 'contacted',
  '2026-10-22', '2026-10-22', '2026-10-22');
insert into public.contact_private (contact_id, message) values ('1eb250b3-f3b9-4644-9e25-3345621c481e', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('38b93691-965f-467b-b974-36c5701ae983', '2026-11-03', 'María del Carmen', 'Ozuna Narváez Luevano Rivero', 'maria.del.carmen.ozuna.narvaez.luevano.rivero91@example.org', '+34 600 061 836', '44203',
  'Valladolid', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'phone', 'active',
  null, '1eb250b3-f3b9-4644-9e25-3345621c481e', '2026-11-03', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '38b93691-965f-467b-b974-36c5701ae983', status = 'converted' where id = '1eb250b3-f3b9-4644-9e25-3345621c481e';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('38b93691-965f-467b-b974-36c5701ae983', 'Rampa María 9', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('38b93691-965f-467b-b974-36c5701ae983', 'child', 2009);
insert into public.family_members (member_id, relationship, birth_year) values ('38b93691-965f-467b-b974-36c5701ae983', 'child', 2009);
insert into public.family_members (member_id, relationship, birth_year) values ('38b93691-965f-467b-b974-36c5701ae983', 'child', 2025);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('38b93691-965f-467b-b974-36c5701ae983', '2026-11-13', 25, 'bank_transfer',
  '2026-11-03', '2027-11-03', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('38b93691-965f-467b-b974-36c5701ae983', '2026-11-03', '2027-11-03');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('325c7201-3e5e-4212-a6f5-febd3a4be9d2', '2025-09-15', 'Anni Pineda Roque Pulido Apodaca', 'anni.pineda.roque.pulido.apodaca8@example.org', '+34 600 041 941', 'web',
  true, 'email', 'contacted',
  '2025-09-15', '2025-09-15', '2025-09-15');
insert into public.contact_private (contact_id, message) values ('325c7201-3e5e-4212-a6f5-febd3a4be9d2', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('cf19b0bd-f13a-401c-ac50-61bb94e9657c', '2025-09-26', 'Anni', 'Pineda Roque Pulido Apodaca', 'anni.pineda.roque.pulido.apodaca8@example.org', '+34 600 041 941', '14523',
  'Telde', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'web', 'active',
  null, '325c7201-3e5e-4212-a6f5-febd3a4be9d2', '2025-09-26', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'cf19b0bd-f13a-401c-ac50-61bb94e9657c', status = 'converted' where id = '325c7201-3e5e-4212-a6f5-febd3a4be9d2';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('cf19b0bd-f13a-401c-ac50-61bb94e9657c', 'Prolongación José Eduardo 6', false, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('cf19b0bd-f13a-401c-ac50-61bb94e9657c', 'child', 2012);
insert into public.family_members (member_id, relationship, birth_year) values ('cf19b0bd-f13a-401c-ac50-61bb94e9657c', 'child', 2021);
insert into public.family_members (member_id, relationship, birth_year) values ('cf19b0bd-f13a-401c-ac50-61bb94e9657c', 'child', 2021);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('cf19b0bd-f13a-401c-ac50-61bb94e9657c', '2025-10-04', 25, 'bank_transfer',
  '2025-09-26', '2026-09-26', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('cf19b0bd-f13a-401c-ac50-61bb94e9657c', '2025-09-26', '2027-09-26');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('649f5f8a-1268-484d-87a2-476bc2a8f759', '2026-10-24', 'Sonia Mascareñas Mena Arreola Sierra', 'sonia.mascarenas.mena.arreola.sierra1@example.org', '+34 600 011 567', 'in_person',
  true, 'email', 'contacted',
  '2026-10-24', '2026-10-24', '2026-10-24');
insert into public.contact_private (contact_id, message) values ('649f5f8a-1268-484d-87a2-476bc2a8f759', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('b385129d-12c4-4091-8a1e-2d6b19beeecb', '2026-10-27', 'Sonia', 'Mascareñas Mena Arreola Sierra', 'sonia.mascarenas.mena.arreola.sierra1@example.org', '+34 600 011 567', '86550',
  'Jerez de la Frontera', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'in_person', 'active',
  null, '649f5f8a-1268-484d-87a2-476bc2a8f759', '2026-10-27', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'b385129d-12c4-4091-8a1e-2d6b19beeecb', status = 'converted' where id = '649f5f8a-1268-484d-87a2-476bc2a8f759';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('b385129d-12c4-4091-8a1e-2d6b19beeecb', 'Explanada María Teresa 2', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('b385129d-12c4-4091-8a1e-2d6b19beeecb', 'child', 2022);
insert into public.family_members (member_id, relationship, birth_year) values ('b385129d-12c4-4091-8a1e-2d6b19beeecb', 'child', 2008);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('b385129d-12c4-4091-8a1e-2d6b19beeecb', '2026-10-28', 25, 'bank_transfer',
  '2026-10-27', '2027-10-27', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('b385129d-12c4-4091-8a1e-2d6b19beeecb', '2026-10-27', '2027-10-27');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('794ef9c9-a19e-421d-abe2-e10b9dfef2b0', '2025-11-13', 'María Elena Melgar Olivares Delagarza Alba', 'maria.elena.melgar.olivares.delagarza.alba63@example.org', '+34 600 081 251', 'web',
  true, 'email', 'contacted',
  '2025-11-13', '2025-11-13', '2025-11-13');
insert into public.contact_private (contact_id, message) values ('794ef9c9-a19e-421d-abe2-e10b9dfef2b0', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('cb23d645-0ce3-4173-8f9f-f1133fb88885', '2025-11-14', 'María Elena', 'Melgar Olivares Delagarza Alba', 'maria.elena.melgar.olivares.delagarza.alba63@example.org', '+34 600 081 251', '66673',
  'Zamora', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'web', 'active',
  null, '794ef9c9-a19e-421d-abe2-e10b9dfef2b0', '2025-11-14', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'cb23d645-0ce3-4173-8f9f-f1133fb88885', status = 'converted' where id = '794ef9c9-a19e-421d-abe2-e10b9dfef2b0';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('cb23d645-0ce3-4173-8f9f-f1133fb88885', 'Manzana Marisol Collazo Deleón, 80', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('cb23d645-0ce3-4173-8f9f-f1133fb88885', 'child', 2010);
insert into public.family_members (member_id, relationship, birth_year) values ('cb23d645-0ce3-4173-8f9f-f1133fb88885', 'child', 2021);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('cb23d645-0ce3-4173-8f9f-f1133fb88885', '2025-11-17', 25, 'cash',
  '2025-11-14', '2026-11-14', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('cb23d645-0ce3-4173-8f9f-f1133fb88885', '2025-11-14', '2027-11-14');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('ebdfe18e-bc0d-4c8f-b521-32a17b606db3', '2025-06-24', 'Verónica Prado Chavarría Valenzuela Barrientos', 'veronica.prado.chavarria.valenzuela.barrientos50@example.org', '+34 600 034 155', 'web',
  true, 'email', 'contacted',
  '2025-06-24', '2025-06-24', '2025-06-24');
insert into public.contact_private (contact_id, message) values ('ebdfe18e-bc0d-4c8f-b521-32a17b606db3', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('fb0e073b-ed77-4a47-8501-3a8add449879', '2025-06-27', 'Verónica', 'Prado Chavarría Valenzuela Barrientos', 'veronica.prado.chavarria.valenzuela.barrientos50@example.org', '+34 600 034 155', '03844',
  'Roquetas de Mar', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'web', 'exempt',
  null, 'ebdfe18e-bc0d-4c8f-b521-32a17b606db3', '2025-06-27', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'fb0e073b-ed77-4a47-8501-3a8add449879', status = 'converted' where id = 'ebdfe18e-bc0d-4c8f-b521-32a17b606db3';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('fb0e073b-ed77-4a47-8501-3a8add449879', 'Arroyo Berta Marroquín Venegas 15', true, 'general', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('fb0e073b-ed77-4a47-8501-3a8add449879', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.family_members (member_id, relationship, birth_year) values ('fb0e073b-ed77-4a47-8501-3a8add449879', 'child', 2013);
insert into public.family_members (member_id, relationship, birth_year) values ('fb0e073b-ed77-4a47-8501-3a8add449879', 'child', 2011);
insert into public.family_members (member_id, relationship, birth_year) values ('fb0e073b-ed77-4a47-8501-3a8add449879', 'child', 2012);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('546e4df4-c553-49b4-9a95-19b291dfe0a2', '2026-10-27', 'Ana Bueno Ordóñez Valenzuela Fuentes', 'ana.bueno.ordonez.valenzuela.fuentes80@example.org', '+34 600 004 230', 'web',
  true, 'email', 'contacted',
  '2026-10-27', '2026-10-27', '2026-10-27');
insert into public.contact_private (contact_id, message) values ('546e4df4-c553-49b4-9a95-19b291dfe0a2', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('fa8e28f6-1435-461c-b9db-0984d7827f4b', '2026-11-13', 'Ana', 'Bueno Ordóñez Valenzuela Fuentes', 'ana.bueno.ordonez.valenzuela.fuentes80@example.org', '+34 600 004 230', '07087',
  'Móstoles', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'web', 'issue',
  'Possible duplicate: missing ID document', '546e4df4-c553-49b4-9a95-19b291dfe0a2', '2026-11-13', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'fa8e28f6-1435-461c-b9db-0984d7827f4b', status = 'converted' where id = '546e4df4-c553-49b4-9a95-19b291dfe0a2';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('fa8e28f6-1435-461c-b9db-0984d7827f4b', 'Glorieta Elisa Camacho Galarza 87', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('fa8e28f6-1435-461c-b9db-0984d7827f4b', 'child', 2026);
insert into public.family_members (member_id, relationship, birth_year) values ('fa8e28f6-1435-461c-b9db-0984d7827f4b', 'child', 2015);
insert into public.family_members (member_id, relationship, birth_year) values ('fa8e28f6-1435-461c-b9db-0984d7827f4b', 'child', 2015);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('654e4b90-11d6-4f92-8e24-6c59c7599814', '2025-09-28', 'Ana María Delacrúz Corrales Santillán Curiel', 'ana.maria.delacruz.corrales.santillan.curiel22@example.org', '+34 600 022 412', 'whatsapp',
  true, 'email', 'contacted',
  '2025-09-28', '2025-09-28', '2025-09-28');
insert into public.contact_private (contact_id, message) values ('654e4b90-11d6-4f92-8e24-6c59c7599814', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('ae2e3e98-0e24-4ed7-afe7-057afb6fee9c', '2025-10-04', 'Ana María', 'Delacrúz Corrales Santillán Curiel', 'ana.maria.delacruz.corrales.santillan.curiel22@example.org', '+34 600 022 412', '64934',
  'Vigo', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'whatsapp', 'pending_payment',
  null, '654e4b90-11d6-4f92-8e24-6c59c7599814', '2025-10-04', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'ae2e3e98-0e24-4ed7-afe7-057afb6fee9c', status = 'converted' where id = '654e4b90-11d6-4f92-8e24-6c59c7599814';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('ae2e3e98-0e24-4ed7-afe7-057afb6fee9c', 'Arrabal Hernán s/n.', false, 'general', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('ae2e3e98-0e24-4ed7-afe7-057afb6fee9c', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.family_members (member_id, relationship, birth_year) values ('ae2e3e98-0e24-4ed7-afe7-057afb6fee9c', 'child', 2025);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('196a7cd1-f9bf-426c-923f-1994f3385ac1', '2025-07-22', 'Mayte Corona Borrego Vanegas Barela', 'mayte.corona.borrego.vanegas.barela70@example.org', '+34 600 065 171', 'phone',
  true, 'email', 'contacted',
  '2025-07-22', '2025-07-22', '2025-07-22');
insert into public.contact_private (contact_id, message) values ('196a7cd1-f9bf-426c-923f-1994f3385ac1', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('d8692b28-dd03-4e1b-b3bd-4c5a480e2ab7', '2025-08-10', 'Mayte', 'Corona Borrego Vanegas Barela', 'mayte.corona.borrego.vanegas.barela70@example.org', '+34 600 065 171', '35393',
  'Chiclana de la Frontera', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'phone', 'pending_payment',
  null, '196a7cd1-f9bf-426c-923f-1994f3385ac1', '2025-08-10', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'd8692b28-dd03-4e1b-b3bd-4c5a480e2ab7', status = 'converted' where id = '196a7cd1-f9bf-426c-923f-1994f3385ac1';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('d8692b28-dd03-4e1b-b3bd-4c5a480e2ab7', 'Jardines Alfredo, 3', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('d8692b28-dd03-4e1b-b3bd-4c5a480e2ab7', 'child', 2012);
insert into public.family_members (member_id, relationship, birth_year) values ('d8692b28-dd03-4e1b-b3bd-4c5a480e2ab7', 'child', 2019);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('894112c1-269f-4dbc-b84e-666aeb8dac16', '2025-01-20', 'Ariadna Magaña Marroquín Tafoya Varela', 'ariadna.magana.marroquin.tafoya.varela52@example.org', '+34 600 006 946', 'in_person',
  true, 'email', 'contacted',
  '2025-01-20', '2025-01-20', '2025-01-20');
insert into public.contact_private (contact_id, message) values ('894112c1-269f-4dbc-b84e-666aeb8dac16', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('7418bf5d-92cf-4253-a78c-6a5024eae880', '2025-01-29', 'Ariadna', 'Magaña Marroquín Tafoya Varela', 'ariadna.magana.marroquin.tafoya.varela52@example.org', '+34 600 006 946', '95679',
  'Gandía', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'in_person', 'exempt',
  null, '894112c1-269f-4dbc-b84e-666aeb8dac16', '2025-01-29', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '7418bf5d-92cf-4253-a78c-6a5024eae880', status = 'converted' where id = '894112c1-269f-4dbc-b84e-666aeb8dac16';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('7418bf5d-92cf-4253-a78c-6a5024eae880', 'Glorieta Eduardo Longoria Almanza 4', true, 'in_progress', false);
insert into public.family_members (member_id, relationship, birth_year) values ('7418bf5d-92cf-4253-a78c-6a5024eae880', 'child', 2010);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('d114715c-9dc3-466f-8c5e-75fea9b7eacb', '2026-09-06', 'Olivia Segura Ortega Corral Montemayor', 'olivia.segura.ortega.corral.montemayor88@example.org', '+34 600 010 439', 'in_person',
  true, 'email', 'contacted',
  '2026-09-06', '2026-09-06', '2026-09-06');
insert into public.contact_private (contact_id, message) values ('d114715c-9dc3-466f-8c5e-75fea9b7eacb', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('7e05b478-35f7-4069-b45f-76bc8837c306', '2026-09-18', 'Olivia', 'Segura Ortega Corral Montemayor', 'olivia.segura.ortega.corral.montemayor88@example.org', '+34 600 010 439', '79692',
  'Elche', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'in_person', 'pending_payment',
  null, 'd114715c-9dc3-466f-8c5e-75fea9b7eacb', '2026-09-18', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '7e05b478-35f7-4069-b45f-76bc8837c306', status = 'converted' where id = 'd114715c-9dc3-466f-8c5e-75fea9b7eacb';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('7e05b478-35f7-4069-b45f-76bc8837c306', 'Manzana Julio Apodaca Girón 4', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('7e05b478-35f7-4069-b45f-76bc8837c306', 'child', 2022);
insert into public.family_members (member_id, relationship, birth_year) values ('7e05b478-35f7-4069-b45f-76bc8837c306', 'child', 2025);
insert into public.family_members (member_id, relationship, birth_year) values ('7e05b478-35f7-4069-b45f-76bc8837c306', 'child', 2025);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', '2026-11-12', 'Emilia Gaona Valentín Enríquez Delapaz', 'emilia.gaona.valentin.enriquez.delapaz39@example.org', '+34 600 010 899', 'email',
  true, 'email', 'contacted',
  '2026-11-12', '2026-11-12', '2026-11-12');
insert into public.contact_private (contact_id, message) values ('78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('d5587030-0bef-456a-91fa-752e5d14d8b1', '2026-12-02', 'Emilia', 'Gaona Valentín Enríquez Delapaz', 'emilia.gaona.valentin.enriquez.delapaz39@example.org', '+34 600 010 899', '97110',
  'Gijón', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'email', 'active',
  null, '78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f', '2026-12-02', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'd5587030-0bef-456a-91fa-752e5d14d8b1', status = 'converted' where id = '78eb8b6b-1e25-4d5f-9242-61f1e5c71d7f';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('d5587030-0bef-456a-91fa-752e5d14d8b1', 'Parcela Manuela, 6', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('d5587030-0bef-456a-91fa-752e5d14d8b1', 'child', 2023);
insert into public.family_members (member_id, relationship, birth_year) values ('d5587030-0bef-456a-91fa-752e5d14d8b1', 'child', 2026);
insert into public.family_members (member_id, relationship, birth_year) values ('d5587030-0bef-456a-91fa-752e5d14d8b1', 'child', 2024);
insert into public.member_cards (member_id, issued_on, expires_on) values ('d5587030-0bef-456a-91fa-752e5d14d8b1', '2026-12-02', '2026-12-02');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('85f3ce26-d937-4855-b7c1-b285eee4f750', '2026-03-21', 'Ramona Espinoza Bernal Ceja Quiñónez', 'ramona.espinoza.bernal.ceja.quinonez24@example.org', '+34 600 028 785', 'phone',
  true, 'email', 'contacted',
  '2026-03-21', '2026-03-21', '2026-03-21');
insert into public.contact_private (contact_id, message) values ('85f3ce26-d937-4855-b7c1-b285eee4f750', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', '2026-04-09', 'Ramona', 'Espinoza Bernal Ceja Quiñónez', 'ramona.espinoza.bernal.ceja.quinonez24@example.org', '+34 600 028 785', '79763',
  'San Sebastían de los Reyes', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'left',
  null, '85f3ce26-d937-4855-b7c1-b285eee4f750', '2026-04-09', true, now(), 'v1',
  false, '2026-11-29');
update public.contacts set member_id = '5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', status = 'converted' where id = '85f3ce26-d937-4855-b7c1-b285eee4f750';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', 'Manzana Esperanza s/n.', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', 'child', 2025);
insert into public.family_members (member_id, relationship, birth_year) values ('5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', 'child', 2008);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', '2026-04-16', 25, 'cash',
  '2026-04-09', '2027-04-09', null);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('5eff35e9-944f-444e-9b87-2f742fb462a6', '2025-05-25', 'Conchita Colón Garrido Lara Rentería', 'conchita.colon.garrido.lara.renteria54@example.org', '+34 600 079 537', 'web',
  true, 'email', 'contacted',
  '2025-05-25', '2025-05-25', '2025-05-25');
insert into public.contact_private (contact_id, message) values ('5eff35e9-944f-444e-9b87-2f742fb462a6', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('49f4ff71-7456-4a84-8802-9a17a946e92f', '2025-05-26', 'Conchita', 'Colón Garrido Lara Rentería', 'conchita.colon.garrido.lara.renteria54@example.org', '+34 600 079 537', '74101',
  'Talavera de la Reina', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'web', 'active',
  null, '5eff35e9-944f-444e-9b87-2f742fb462a6', '2025-05-26', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '49f4ff71-7456-4a84-8802-9a17a946e92f', status = 'converted' where id = '5eff35e9-944f-444e-9b87-2f742fb462a6';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('49f4ff71-7456-4a84-8802-9a17a946e92f', 'Barranco Mónica, 4', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('49f4ff71-7456-4a84-8802-9a17a946e92f', 'child', 2017);
insert into public.family_members (member_id, relationship, birth_year) values ('49f4ff71-7456-4a84-8802-9a17a946e92f', 'child', 2010);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('49f4ff71-7456-4a84-8802-9a17a946e92f', '2025-05-28', 25, 'bank_transfer',
  '2025-05-26', '2026-05-26', null);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('49f4ff71-7456-4a84-8802-9a17a946e92f', '2026-05-31', 25, 'cash',
  '2026-05-26', '2027-05-26', 'Renewal');
insert into public.member_cards (member_id, issued_on, expires_on) values ('49f4ff71-7456-4a84-8802-9a17a946e92f', '2025-05-26', '2027-05-26');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('05768c23-1010-4b2a-ae68-2b981774fad7', '2025-04-21', 'Leonor Solorzano Benítez Velásquez Mota', 'leonor.solorzano.benitez.velasquez.mota62@example.org', '+34 600 024 498', 'email',
  true, 'email', 'contacted',
  '2025-04-21', '2025-04-21', '2025-04-21');
insert into public.contact_private (contact_id, message) values ('05768c23-1010-4b2a-ae68-2b981774fad7', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('6fd5c0f2-0d4d-4895-b7b1-7904b70b5c5c', '2025-05-04', 'Leonor', 'Solorzano Benítez Velásquez Mota', 'leonor.solorzano.benitez.velasquez.mota62@example.org', '+34 600 024 498', '16673',
  'Molina de Segura', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'email', 'pending_payment',
  null, '05768c23-1010-4b2a-ae68-2b981774fad7', '2025-05-04', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '6fd5c0f2-0d4d-4895-b7b1-7904b70b5c5c', status = 'converted' where id = '05768c23-1010-4b2a-ae68-2b981774fad7';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('6fd5c0f2-0d4d-4895-b7b1-7904b70b5c5c', 'Camino Alejandra s/n.', false, 'none', false);
insert into public.family_members (member_id, relationship, birth_year) values ('6fd5c0f2-0d4d-4895-b7b1-7904b70b5c5c', 'child', 2010);
insert into public.family_members (member_id, relationship, birth_year) values ('6fd5c0f2-0d4d-4895-b7b1-7904b70b5c5c', 'child', 2010);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('035925b5-308f-4e6c-bf20-22970bddaeb3', '2026-07-07', 'Anni Aguilar Mota Quiñónez Cabán', 'anni.aguilar.mota.quinonez.caban78@example.org', '+34 600 091 430', 'web',
  true, 'email', 'contacted',
  '2026-07-07', '2026-07-07', '2026-07-07');
insert into public.contact_private (contact_id, message) values ('035925b5-308f-4e6c-bf20-22970bddaeb3', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('826b15b2-320e-4c4d-a853-ccc8d2fea75d', '2026-07-21', 'Anni', 'Aguilar Mota Quiñónez Cabán', 'anni.aguilar.mota.quinonez.caban78@example.org', '+34 600 091 430', '69835',
  'Mijas', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'web', 'issue',
  'Possible duplicate: missing ID document', '035925b5-308f-4e6c-bf20-22970bddaeb3', '2026-07-21', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '826b15b2-320e-4c4d-a853-ccc8d2fea75d', status = 'converted' where id = '035925b5-308f-4e6c-bf20-22970bddaeb3';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('826b15b2-320e-4c4d-a853-ccc8d2fea75d', 'Prolongación Marta 4', false, 'in_progress', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('826b15b2-320e-4c4d-a853-ccc8d2fea75d', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.family_members (member_id, relationship, birth_year) values ('826b15b2-320e-4c4d-a853-ccc8d2fea75d', 'child', 2008);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('466b92df-d908-4021-b914-ce615bc224b1', '2026-11-22', 'Matilde Olivera Puga Vera Sanabria', 'matilde.olivera.puga.vera.sanabria46@example.org', '+34 600 060 663', 'whatsapp',
  true, 'email', 'contacted',
  '2026-11-22', '2026-11-22', '2026-11-22');
insert into public.contact_private (contact_id, message) values ('466b92df-d908-4021-b914-ce615bc224b1', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('db074021-bfe4-4114-9382-7460246e1d22', '2026-12-12', 'Matilde', 'Olivera Puga Vera Sanabria', 'matilde.olivera.puga.vera.sanabria46@example.org', '+34 600 060 663', '14828',
  'San Sebastían de los Reyes', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'whatsapp', 'active',
  null, '466b92df-d908-4021-b914-ce615bc224b1', '2026-12-12', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'db074021-bfe4-4114-9382-7460246e1d22', status = 'converted' where id = '466b92df-d908-4021-b914-ce615bc224b1';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('db074021-bfe4-4114-9382-7460246e1d22', 'Monte Vicente Murillo Pabón, 90', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('db074021-bfe4-4114-9382-7460246e1d22', 'child', 2008);
insert into public.family_members (member_id, relationship, birth_year) values ('db074021-bfe4-4114-9382-7460246e1d22', 'child', 2008);
insert into public.member_cards (member_id, issued_on, expires_on) values ('db074021-bfe4-4114-9382-7460246e1d22', '2026-12-12', '2026-12-12');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('f5df83b4-afda-45a9-89b7-2d5040992d29', '2025-01-11', 'Magdalena Arce Mota Parra Partida', 'magdalena.arce.mota.parra.partida39@example.org', '+34 600 016 546', 'email',
  true, 'email', 'contacted',
  '2025-01-11', '2025-01-11', '2025-01-11');
insert into public.contact_private (contact_id, message) values ('f5df83b4-afda-45a9-89b7-2d5040992d29', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('4de3c974-17b3-4d8e-a556-aaf6e4e8653a', '2025-01-16', 'Magdalena', 'Arce Mota Parra Partida', 'magdalena.arce.mota.parra.partida39@example.org', '+34 600 016 546', '33036',
  'Estepona', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'email', 'exempt',
  null, 'f5df83b4-afda-45a9-89b7-2d5040992d29', '2025-01-16', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '4de3c974-17b3-4d8e-a556-aaf6e4e8653a', status = 'converted' where id = 'f5df83b4-afda-45a9-89b7-2d5040992d29';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('4de3c974-17b3-4d8e-a556-aaf6e4e8653a', 'Parque Josep, 48', true, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('4de3c974-17b3-4d8e-a556-aaf6e4e8653a', 'child', 2014);
insert into public.family_members (member_id, relationship, birth_year) values ('4de3c974-17b3-4d8e-a556-aaf6e4e8653a', 'child', 2014);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('f33bae92-860c-4fff-90cb-4ece373d063e', '2026-02-17', 'Julia Esquivel Ayala Arenas Jurado', 'julia.esquivel.ayala.arenas.jurado61@example.org', '+34 600 044 534', 'phone',
  true, 'email', 'contacted',
  '2026-02-17', '2026-02-17', '2026-02-17');
insert into public.contact_private (contact_id, message) values ('f33bae92-860c-4fff-90cb-4ece373d063e', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('b2c53778-b1e8-45b7-9324-737af618afa3', '2026-03-07', 'Julia', 'Esquivel Ayala Arenas Jurado', 'julia.esquivel.ayala.arenas.jurado61@example.org', '+34 600 044 534', '64548',
  'Rivas-Vaciamadrid', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'phone', 'pending_payment',
  null, 'f33bae92-860c-4fff-90cb-4ece373d063e', '2026-03-07', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'b2c53778-b1e8-45b7-9324-737af618afa3', status = 'converted' where id = 'f33bae92-860c-4fff-90cb-4ece373d063e';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('b2c53778-b1e8-45b7-9324-737af618afa3', 'Explanada Ángela Delvalle Sauceda, 39', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('b2c53778-b1e8-45b7-9324-737af618afa3', 'child', 2008);
insert into public.family_members (member_id, relationship, birth_year) values ('b2c53778-b1e8-45b7-9324-737af618afa3', 'child', 2009);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('c32d63db-e696-4b25-aa4f-9d14ff1553ee', '2025-09-18', 'Lola Peralta Bahena Vega Godoy', 'lola.peralta.bahena.vega.godoy97@example.org', '+34 600 042 749', 'phone',
  true, 'email', 'contacted',
  '2025-09-18', '2025-09-18', '2025-09-18');
insert into public.contact_private (contact_id, message) values ('c32d63db-e696-4b25-aa4f-9d14ff1553ee', 'Asking for information about the single-parent family certificate.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('d62945e8-c172-453d-815f-35b886eb8ce7', '2025-10-03', 'Lola', 'Peralta Bahena Vega Godoy', 'lola.peralta.bahena.vega.godoy97@example.org', '+34 600 042 749', '58084',
  'Alcalá de Henares', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'phone', 'issue',
  'Possible duplicate: missing ID document', 'c32d63db-e696-4b25-aa4f-9d14ff1553ee', '2025-10-03', true, now(), 'v1',
  true, null);
update public.contacts set member_id = 'd62945e8-c172-453d-815f-35b886eb8ce7', status = 'converted' where id = 'c32d63db-e696-4b25-aa4f-9d14ff1553ee';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('d62945e8-c172-453d-815f-35b886eb8ce7', 'Travesía Javier 65', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('d62945e8-c172-453d-815f-35b886eb8ce7', 'child', 2008);
insert into public.family_members (member_id, relationship, birth_year) values ('d62945e8-c172-453d-815f-35b886eb8ce7', 'child', 2026);
insert into public.family_members (member_id, relationship, birth_year) values ('d62945e8-c172-453d-815f-35b886eb8ce7', 'child', 2018);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('28ffb66a-44ed-434c-b9d6-f395ecf73e84', '2026-03-08', 'Leticia Menéndez Cervántez Quiñónez Madrid', 'leticia.menendez.cervantez.quinonez.madrid71@example.org', '+34 600 084 718', 'whatsapp',
  true, 'email', 'contacted',
  '2026-03-08', '2026-03-08', '2026-03-08');
insert into public.contact_private (contact_id, message) values ('28ffb66a-44ed-434c-b9d6-f395ecf73e84', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('66336591-2405-428d-accd-31d03585af2a', '2026-03-13', 'Leticia', 'Menéndez Cervántez Quiñónez Madrid', 'leticia.menendez.cervantez.quinonez.madrid71@example.org', '+34 600 084 718', '71637',
  'San Fernando', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'whatsapp', 'pending_payment',
  null, '28ffb66a-44ed-434c-b9d6-f395ecf73e84', '2026-03-13', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '66336591-2405-428d-accd-31d03585af2a', status = 'converted' where id = '28ffb66a-44ed-434c-b9d6-f395ecf73e84';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('66336591-2405-428d-accd-31d03585af2a', 'Poblado Estela Apodaca Alejandro, 91', false, 'special', false);
insert into public.family_members (member_id, relationship, birth_year) values ('66336591-2405-428d-accd-31d03585af2a', 'child', 2024);
insert into public.family_members (member_id, relationship, birth_year) values ('66336591-2405-428d-accd-31d03585af2a', 'child', 2017);
insert into public.family_members (member_id, relationship, birth_year) values ('66336591-2405-428d-accd-31d03585af2a', 'child', 2025);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('d61f6519-a841-44e6-b512-089862e8c6b6', '2025-03-08', 'Victoria Espinosa de los Monteros Martínez Lozada Baeza', 'victoria.espinosa.de.los.monteros.martinez.lozada.baeza71@example.org', '+34 600 046 585', 'email',
  true, 'email', 'contacted',
  '2025-03-08', '2025-03-08', '2025-03-08');
insert into public.contact_private (contact_id, message) values ('d61f6519-a841-44e6-b512-089862e8c6b6', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', '2025-03-17', 'Victoria', 'Espinosa de los Monteros Martínez Lozada Baeza', 'victoria.espinosa.de.los.monteros.martinez.lozada.baeza71@example.org', '+34 600 046 585', '39500',
  'Manresa', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'email', 'active',
  null, 'd61f6519-a841-44e6-b512-089862e8c6b6', '2025-03-17', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', status = 'converted' where id = 'd61f6519-a841-44e6-b512-089862e8c6b6';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', 'Colegio Manuel Sánchez Noriega s/n.', false, 'general', true);
insert into public.family_members (member_id, relationship, birth_year) values ('e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', 'child', 2016);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', '2025-03-22', 25, 'cash',
  '2025-03-17', '2026-03-17', null);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', '2026-03-19', 25, 'bank_transfer',
  '2026-03-17', '2027-03-17', 'Renewal');
insert into public.member_cards (member_id, issued_on, expires_on) values ('e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', '2025-03-17', '2027-03-17');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('97f32604-653a-4f24-abee-dc41a64eab0d', '2026-10-11', 'Matilde Ortiz Soto Valdés Collazo', 'matilde.ortiz.soto.valdes.collazo63@example.org', '+34 600 083 785', 'web',
  true, 'email', 'contacted',
  '2026-10-11', '2026-10-11', '2026-10-11');
insert into public.contact_private (contact_id, message) values ('97f32604-653a-4f24-abee-dc41a64eab0d', 'Would like to join the association.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('a39aad92-119a-4d6f-9261-d79d6ca0719c', '2026-10-24', 'Matilde', 'Ortiz Soto Valdés Collazo', 'matilde.ortiz.soto.valdes.collazo63@example.org', '+34 600 083 785', '77610',
  'Sevilla', '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'web', 'issue',
  'Possible duplicate: missing ID document', '97f32604-653a-4f24-abee-dc41a64eab0d', '2026-10-24', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'a39aad92-119a-4d6f-9261-d79d6ca0719c', status = 'converted' where id = '97f32604-653a-4f24-abee-dc41a64eab0d';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('a39aad92-119a-4d6f-9261-d79d6ca0719c', 'Avenida Inés s/n.', false, 'general', false);
insert into public.family_members (member_id, relationship, birth_year) values ('a39aad92-119a-4d6f-9261-d79d6ca0719c', 'child', 2026);
insert into public.family_members (member_id, relationship, birth_year) values ('a39aad92-119a-4d6f-9261-d79d6ca0719c', 'child', 2009);
insert into public.family_members (member_id, relationship, birth_year) values ('a39aad92-119a-4d6f-9261-d79d6ca0719c', 'child', 2014);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('64472085-68fd-46bf-aa93-5c39c144aa22', '2025-01-05', 'Francisca Casas Estévez Reynoso Quintanilla', 'francisca.casas.estevez.reynoso.quintanilla92@example.org', '+34 600 036 823', 'in_person',
  true, 'email', 'contacted',
  '2025-01-05', '2025-01-05', '2025-01-05');
insert into public.contact_private (contact_id, message) values ('64472085-68fd-46bf-aa93-5c39c144aa22', 'Needs help with housing assistance applications.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('7bf73e2a-cc42-4eae-bd88-41b35731be7d', '2025-01-16', 'Francisca', 'Casas Estévez Reynoso Quintanilla', 'francisca.casas.estevez.reynoso.quintanilla92@example.org', '+34 600 036 823', '51911',
  'Bilbao', 'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'in_person', 'active',
  null, '64472085-68fd-46bf-aa93-5c39c144aa22', '2025-01-16', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '7bf73e2a-cc42-4eae-bd88-41b35731be7d', status = 'converted' where id = '64472085-68fd-46bf-aa93-5c39c144aa22';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('7bf73e2a-cc42-4eae-bd88-41b35731be7d', 'Subida Mario Valdivia Quintanilla, 1', false, 'special', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('7bf73e2a-cc42-4eae-bd88-41b35731be7d', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.family_members (member_id, relationship, birth_year) values ('7bf73e2a-cc42-4eae-bd88-41b35731be7d', 'child', 2013);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('7bf73e2a-cc42-4eae-bd88-41b35731be7d', '2025-01-21', 25, 'bank_transfer',
  '2025-01-16', '2026-01-16', null);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('7bf73e2a-cc42-4eae-bd88-41b35731be7d', '2026-01-21', 25, 'bizum',
  '2026-01-16', '2027-01-16', 'Renewal');
insert into public.member_cards (member_id, issued_on, expires_on) values ('7bf73e2a-cc42-4eae-bd88-41b35731be7d', '2025-01-16', '2027-01-16');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('fedc28af-a1e4-4857-b767-254ff04a2a3e', '2025-01-04', 'Juana Zaragoza Soto Badillo Treviño', 'juana.zaragoza.soto.badillo.trevino42@example.org', '+34 600 038 854', 'whatsapp',
  true, 'email', 'contacted',
  '2025-01-04', '2025-01-04', '2025-01-04');
insert into public.contact_private (contact_id, message) values ('fedc28af-a1e4-4857-b767-254ff04a2a3e', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('c174d597-faf4-47d8-8f90-e00edbd3700f', '2025-01-14', 'Juana', 'Zaragoza Soto Badillo Treviño', 'juana.zaragoza.soto.badillo.trevino42@example.org', '+34 600 038 854', '45912',
  'Roquetas de Mar', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'whatsapp', 'active',
  null, 'fedc28af-a1e4-4857-b767-254ff04a2a3e', '2025-01-14', true, now(), 'v1',
  false, null);
update public.contacts set member_id = 'c174d597-faf4-47d8-8f90-e00edbd3700f', status = 'converted' where id = 'fedc28af-a1e4-4857-b767-254ff04a2a3e';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('c174d597-faf4-47d8-8f90-e00edbd3700f', 'Ramal Anni, 1', false, 'special', true);
insert into public.member_special_zones (member_id, special_zone_id) values ('c174d597-faf4-47d8-8f90-e00edbd3700f', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.family_members (member_id, relationship, birth_year) values ('c174d597-faf4-47d8-8f90-e00edbd3700f', 'child', 2024);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('c174d597-faf4-47d8-8f90-e00edbd3700f', '2025-01-14', 25, 'bank_transfer',
  '2025-01-14', '2026-01-14', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('c174d597-faf4-47d8-8f90-e00edbd3700f', '2025-01-14', '2027-01-14');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('e3599d5d-e3e5-457e-a328-a84c0babf6cd', '2025-02-13', 'Lourdes Lira Carranza Gastélum Corrales', 'lourdes.lira.carranza.gastelum.corrales62@example.org', '+34 600 062 937', 'whatsapp',
  true, 'email', 'contacted',
  '2025-02-13', '2025-02-13', '2025-02-13');
insert into public.contact_private (contact_id, message) values ('e3599d5d-e3e5-457e-a328-a84c0babf6cd', 'Single parent with two children, asking about available support.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('108bcd62-a12b-4290-8826-521399408c05', '2025-03-02', 'Lourdes', 'Lira Carranza Gastélum Corrales', 'lourdes.lira.carranza.gastelum.corrales62@example.org', '+34 600 062 937', '60598',
  'Burgos', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'whatsapp', 'exempt',
  null, 'e3599d5d-e3e5-457e-a328-a84c0babf6cd', '2025-03-02', true, now(), 'v1',
  false, null);
update public.contacts set member_id = '108bcd62-a12b-4290-8826-521399408c05', status = 'converted' where id = 'e3599d5d-e3e5-457e-a328-a84c0babf6cd';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('108bcd62-a12b-4290-8826-521399408c05', 'Vía Lourdes Ocampo Marroquín 9', true, 'general', true);
insert into public.family_members (member_id, relationship, birth_year) values ('108bcd62-a12b-4290-8826-521399408c05', 'child', 2025);
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('0b3821af-4e0e-4f9c-a362-3d9fd44f61b8', '2026-08-16', 'Cecilia Treviño Valdivia Madera Perea', 'cecilia.trevino.valdivia.madera.perea95@example.org', '+34 600 083 083', 'whatsapp',
  true, 'email', 'contacted',
  '2026-08-16', '2026-08-16', '2026-08-16');
insert into public.contact_private (contact_id, message) values ('0b3821af-4e0e-4f9c-a362-3d9fd44f61b8', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, postal_code, municipality, region_id,
  origin, status, issue_reason, contact_id, welcome_email_sent_on, in_broadcast_groups, gdpr_consent_at, gdpr_consent_version,
  communications_consent, left_on)
values ('4631e7fc-5f0e-4262-9c10-e563bb33b454', '2026-08-20', 'Cecilia', 'Treviño Valdivia Madera Perea', 'cecilia.trevino.valdivia.madera.perea95@example.org', '+34 600 083 083', '73287',
  'Oviedo', '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'whatsapp', 'active',
  null, '0b3821af-4e0e-4f9c-a362-3d9fd44f61b8', '2026-08-20', true, now(), 'v1',
  true, null);
update public.contacts set member_id = '4631e7fc-5f0e-4262-9c10-e563bb33b454', status = 'converted' where id = '0b3821af-4e0e-4f9c-a362-3d9fd44f61b8';
insert into public.member_private (member_id, address, fee_exempt, single_parent_title_category, family_has_care_needs)
values ('4631e7fc-5f0e-4262-9c10-e563bb33b454', 'Colegio José Emilio 62', false, 'in_progress', false);
insert into public.member_special_zones (member_id, special_zone_id) values ('4631e7fc-5f0e-4262-9c10-e563bb33b454', 'c2d1e0ae-90b5-4113-840c-a709d8a4c196');
insert into public.family_members (member_id, relationship, birth_year) values ('4631e7fc-5f0e-4262-9c10-e563bb33b454', 'child', 2011);
insert into public.family_members (member_id, relationship, birth_year) values ('4631e7fc-5f0e-4262-9c10-e563bb33b454', 'child', 2010);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end, notes)
values ('4631e7fc-5f0e-4262-9c10-e563bb33b454', '2026-08-21', 25, 'bank_transfer',
  '2026-08-20', '2027-08-20', null);
insert into public.member_cards (member_id, issued_on, expires_on) values ('4631e7fc-5f0e-4262-9c10-e563bb33b454', '2026-08-20', '2027-08-20');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('555e090d-6a64-46fd-959a-9a5f6ffdd4d0', '2026-08-28', 'Cristina Luevano Ceballos Maestas Nieves', 'cristina.luevano.ceballos.maestas.nieves14@example.org', '+34 600 066 076', 'in_person',
  true, 'email', 'contacted',
  '2026-08-28', '2026-08-28', '2026-08-28');
insert into public.contact_private (contact_id, message) values ('555e090d-6a64-46fd-959a-9a5f6ffdd4d0', 'Needs help with housing assistance applications.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('46f2347d-c051-46d2-8895-92eb3786192a', '2026-04-20', 'Ariadna Cano Treviño Patiño Altamirano', 'ariadna.cano.trevino.patino.altamirano90@example.org', '+34 600 041 107', 'in_person',
  false, null, 'pending',
  '2026-04-20', '2026-04-20', '2026-04-20');
insert into public.contact_private (contact_id, message) values ('46f2347d-c051-46d2-8895-92eb3786192a', 'Wants to know about upcoming family activities.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('59caf9fc-2fd8-4ba4-8f07-40cc510b5ca0', '2025-02-18', 'Ramona Ybarra Gómez Gómez Fonseca', 'ramona.ybarra.gomez.gomez.fonseca19@example.org', '+34 600 041 403', 'phone',
  true, 'email', 'contacted',
  '2025-02-18', '2025-02-18', '2025-02-18');
insert into public.contact_private (contact_id, message) values ('59caf9fc-2fd8-4ba4-8f07-40cc510b5ca0', 'Asking for information about the single-parent family certificate.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('a34ac1d0-8413-4d80-9279-a93c5f42e19d', '2026-07-18', 'Ariadna Hinojosa Segovia Camarillo Méndez', 'ariadna.hinojosa.segovia.camarillo.mendez91@example.org', '+34 600 069 588', 'email',
  true, 'email', 'discarded',
  '2026-07-18', '2026-07-18', '2026-07-18');
insert into public.contact_private (contact_id, message) values ('a34ac1d0-8413-4d80-9279-a93c5f42e19d', 'Single parent with two children, asking about available support.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('09ab6b97-48c4-41df-922f-ffcfd5151e3e', '2026-04-21', 'Berta Camacho Arias Figueroa Garay', 'berta.camacho.arias.figueroa.garay83@example.org', '+34 600 086 325', 'whatsapp',
  true, 'email', 'contacted',
  '2026-04-21', '2026-04-21', '2026-04-21');
insert into public.contact_private (contact_id, message) values ('09ab6b97-48c4-41df-922f-ffcfd5151e3e', 'Single parent with two children, asking about available support.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('7ca2e891-6ee9-4b61-8601-371baa7ae6ac', '2025-09-29', 'Ana María Tafoya Arroyo Ybarra Venegas', 'ana.maria.tafoya.arroyo.ybarra.venegas52@example.org', '+34 600 032 883', 'email',
  true, 'email', 'discarded',
  '2025-09-29', '2025-09-29', '2025-09-29');
insert into public.contact_private (contact_id, message) values ('7ca2e891-6ee9-4b61-8601-371baa7ae6ac', 'Wants to know about upcoming family activities.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('6f06d794-fac9-469c-aa21-1537ac623ebc', '2025-07-15', 'Mariana Lozada Menéndez Zamudio Montalvo', 'mariana.lozada.menendez.zamudio.montalvo28@example.org', '+34 600 075 208', 'email',
  false, null, 'pending',
  '2025-07-15', '2025-07-15', '2025-07-15');
insert into public.contact_private (contact_id, message) values ('6f06d794-fac9-469c-aa21-1537ac623ebc', 'Would like to join the association.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('0ba1b140-813b-4ac3-be47-a7760a30d236', '2026-11-20', 'Amalia Córdova Valencia Prieto Batista', 'amalia.cordova.valencia.prieto.batista79@example.org', '+34 600 050 162', 'in_person',
  true, 'email', 'discarded',
  '2026-11-20', '2026-11-20', '2026-11-20');
insert into public.contact_private (contact_id, message) values ('0ba1b140-813b-4ac3-be47-a7760a30d236', 'Wants to know about upcoming family activities.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('a23988b9-3fce-4551-93e4-aaaed1ca3e98', '2025-02-23', 'Rosario Guardado Tejada Orellana Vega', 'rosario.guardado.tejada.orellana.vega2@example.org', '+34 600 092 803', 'phone',
  false, null, 'pending',
  '2025-02-23', '2025-02-23', '2025-02-23');
insert into public.contact_private (contact_id, message) values ('a23988b9-3fce-4551-93e4-aaaed1ca3e98', 'Wants to know about upcoming family activities.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('3b740e1f-4e1f-480b-a0e0-39a00e804767', '2025-04-20', 'Mariana Ávalos Valles Arias Alarcón', 'mariana.avalos.valles.arias.alarcon74@example.org', '+34 600 066 909', 'web',
  false, null, 'pending',
  '2025-04-20', '2025-04-20', '2025-04-20');
insert into public.contact_private (contact_id, message) values ('3b740e1f-4e1f-480b-a0e0-39a00e804767', 'Single parent with two children, asking about available support.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('8115223d-653d-4b48-906b-ba33406f9b34', '2026-08-14', 'Catalina Cervantes Mota Reyes Nieves', 'catalina.cervantes.mota.reyes.nieves8@example.org', '+34 600 020 932', 'phone',
  true, 'email', 'discarded',
  '2026-08-14', '2026-08-14', '2026-08-14');
insert into public.contact_private (contact_id, message) values ('8115223d-653d-4b48-906b-ba33406f9b34', 'Needs help with housing assistance applications.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('56a16422-f63a-484c-a2cf-a410b48789a7', '2026-02-08', 'María Gurule Mena Ledesma Perales', 'maria.gurule.mena.ledesma.perales97@example.org', '+34 600 062 865', 'in_person',
  true, 'email', 'discarded',
  '2026-02-08', '2026-02-08', '2026-02-08');
insert into public.contact_private (contact_id, message) values ('56a16422-f63a-484c-a2cf-a410b48789a7', 'Wants to know about upcoming family activities.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('7faa22ad-1bf7-497a-9d1d-c01553eba21b', '2026-03-09', 'Ana Luisa Alaníz Durán Romero Menéndez', 'ana.luisa.alaniz.duran.romero.menendez76@example.org', '+34 600 025 205', 'whatsapp',
  false, null, 'pending',
  '2026-03-09', '2026-03-09', '2026-03-09');
insert into public.contact_private (contact_id, message) values ('7faa22ad-1bf7-497a-9d1d-c01553eba21b', 'Asking for information about the single-parent family certificate.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('ac849c52-9882-40b7-99c1-516496078f9c', '2026-03-31', 'Micaela Alejandro Feliciano Covarrubias Lebrón', 'micaela.alejandro.feliciano.covarrubias.lebron14@example.org', '+34 600 008 183', 'web',
  true, 'email', 'contacted',
  '2026-03-31', '2026-03-31', '2026-03-31');
insert into public.contact_private (contact_id, message) values ('ac849c52-9882-40b7-99c1-516496078f9c', 'Wants to know about upcoming family activities.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('9fbff6ba-a452-48c7-bb9b-7eb448f74be3', '2025-10-02', 'María de los Ángeles Carvajal Mata Mora Cabán', 'maria.de.los.angeles.carvajal.mata.mora.caban6@example.org', '+34 600 067 376', 'in_person',
  true, 'email', 'contacted',
  '2025-10-02', '2025-10-02', '2025-10-02');
insert into public.contact_private (contact_id, message) values ('9fbff6ba-a452-48c7-bb9b-7eb448f74be3', 'Asking for information about the single-parent family certificate.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('3763fb6d-dffd-444f-97ba-5b03df278012', '2026-10-06', 'Débora Barraza Perea Muñoz Vanegas', 'debora.barraza.perea.munoz.vanegas3@example.org', '+34 600 071 405', 'whatsapp',
  true, 'email', 'contacted',
  '2026-10-06', '2026-10-06', '2026-10-06');
insert into public.contact_private (contact_id, message) values ('3763fb6d-dffd-444f-97ba-5b03df278012', 'Single parent with two children, asking about available support.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('ba3e1dbf-332e-43cd-b0a4-bef2bc0d5615', '2025-02-24', 'Marisol Lucero Banda Ochoa Pabón', 'marisol.lucero.banda.ochoa.pabon30@example.org', '+34 600 090 996', 'whatsapp',
  true, 'email', 'contacted',
  '2025-02-24', '2025-02-24', '2025-02-24');
insert into public.contact_private (contact_id, message) values ('ba3e1dbf-332e-43cd-b0a4-bef2bc0d5615', 'Would like to join the association.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('b6e15f1e-d536-43b7-83f8-54ba191bb9d5', '2025-12-08', 'Anita Alonso Aparicio Hernández Briones', 'anita.alonso.aparicio.hernandez.briones8@example.org', '+34 600 074 379', 'whatsapp',
  true, 'email', 'contacted',
  '2025-12-08', '2025-12-08', '2025-12-08');
insert into public.contact_private (contact_id, message) values ('b6e15f1e-d536-43b7-83f8-54ba191bb9d5', 'Needs help with housing assistance applications.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('83742482-730e-44cf-97e6-a13dbd79efa9', '2026-09-07', 'Ester Cintrón Gaitán Toledo Rendón', 'ester.cintron.gaitan.toledo.rendon84@example.org', '+34 600 070 817', 'whatsapp',
  true, 'email', 'contacted',
  '2026-09-07', '2026-09-07', '2026-09-07');
insert into public.contact_private (contact_id, message) values ('83742482-730e-44cf-97e6-a13dbd79efa9', 'Would like to join the association.');
insert into public.contacts (id, contacted_on, full_name, email, phone, entry_channel, responded, response_channel, status,
  gdpr_consent_at, created_at, updated_at)
values ('7d79c2e5-4c4d-4a84-8693-584e189539de', '2026-09-18', 'María del Carmen Saldivar Álvarez Carrero Portillo', 'maria.del.carmen.saldivar.alvarez.carrero.portillo54@example.org', '+34 600 010 696', 'whatsapp',
  false, null, 'pending',
  '2026-09-18', '2026-09-18', '2026-09-18');
insert into public.contact_private (contact_id, message) values ('7d79c2e5-4c4d-4a84-8693-584e189539de', 'Wants to know about upcoming family activities.');
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('390fbad6-0126-489c-974a-95b0a7f9a3ca', '2025-03-10', 'Lucía', 'Navarro Gil', 'lucia.navarro.gil@example.org', '+34 600 056 318', 'Sevilla',
  'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'phone', 'pending_payment', null, null,
  now(), 'v1', null, null);
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('2fb7b069-b6e1-4ed3-8e6d-ef326df533de', '2026-10-02', 'Lucia', 'Navarro', null, '+34 600 056 318', 'Santiago de Compostela',
  'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'phone', 'issue', 'Possible duplicate: registered again by phone', '390fbad6-0126-489c-974a-95b0a7f9a3ca',
  now(), 'v1', null, null);
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('01702eb6-5001-4092-af28-d89f9d7c2ab8', '2025-06-01', 'Rocío', 'Martín Vidal', 'rocio.martin.vidal@example.org', '+34 600 056 016', 'Cartagena',
  'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'phone', 'pending_payment', null, null,
  now(), 'v1', null, null);
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('766b5dec-bfb3-4dd1-bb5d-651b4d9a6054', '2026-09-15', 'Rocio', 'Martin', 'ROCIO.MARTIN.VIDAL@EXAMPLE.ORG', null, 'Roquetas de Mar',
  'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'phone', 'pending_payment', null, null,
  now(), 'v1', null, null);
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('63832eaa-ff0d-475d-bfb1-2976434e1e2f', '2025-11-20', 'María José', 'García López', null, '+34 600 033 070', 'Talavera de la Reina',
  '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'pending_payment', null, null,
  now(), 'v1', null, null);
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('141b0b60-428c-4aa2-aaa3-fe64381a437d', '2026-05-04', 'Maria Jose', 'Garcia Lopez', null, '+34 600 059 220', 'Santa Coloma de Gramanet',
  '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'phone', 'pending_payment', null, null,
  now(), 'v1', null, null);
insert into public.contacts (contacted_on, full_name, email, phone, entry_channel, status, created_at, updated_at)
values ('2026-11-20', 'Lucía Navarro', 'lucia.navarro.gil@example.org', null, 'web', 'pending', '2026-11-20', '2026-11-20');
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('cdd54501-29f0-4b85-864f-052c173f1421', '2025-12-05', 'Ana Luisa', 'Lebrón Deleón Niño Rolón', 'ana.luisa.lebron.deleon.nino.rolon34@example.org', '+34 600 038 168', 'Santa Lucía de Tirajana',
  'd6f51486-5124-44b2-9b87-03e3e0a30fc6', 'phone', 'active', null, null,
  now(), 'v1', null, null);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('cdd54501-29f0-4b85-864f-052c173f1421', '2025-12-05', 25, 'bizum', '2025-12-05', '2026-12-05');
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('0f8fba61-273c-4be8-8550-129e5bb97bd8', '2025-12-18', 'Barbara', 'Quiñónez Carrión Holguín Puga', 'barbara.quinonez.carrion.holguin.puga46@example.org', '+34 600 051 066', 'Chiclana de la Frontera',
  '7ae32923-9386-4d11-8e77-1c6d1534fbf7', 'phone', 'active', null, null,
  now(), 'v1', null, null);
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('0f8fba61-273c-4be8-8550-129e5bb97bd8', '2025-12-18', 25, 'bizum', '2025-12-18', '2026-12-18');
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('c27e7817-6ae3-408f-9e58-df9a7d6e0705', '2016-01-15', 'María Elena', 'Rivera Suárez Sarabia Verdugo', 'maria.elena.rivera.suarez.sarabia.verdugo6@example.org', '+34 600 094 160', 'Palma de Mallorca',
  '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'phone', 'left', null, null,
  now(), 'v1', '2018-06-30', 'Voluntary');
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('c27e7817-6ae3-408f-9e58-df9a7d6e0705', '2017-01-15', 25, 'cash', '2017-01-15', '2018-01-15');
insert into public.members (id, joined_on, first_name, last_name, email, phone, municipality, region_id, origin, status,
  issue_reason, possible_duplicate_of, gdpr_consent_at, gdpr_consent_version, left_on, leave_reason)
values ('ff6bc9da-6554-43e6-a8c9-f53f05e7e839', '2016-01-15', 'Marcela', 'Olvera Treviño Ferrer Casares', 'marcela.olvera.trevino.ferrer.casares71@example.org', '+34 600 084 673', 'Cerdañola del Vallés',
  '3346f9f7-927b-44fd-8890-c00d2ae891c8', 'phone', 'left', null, null,
  now(), 'v1', '2019-12-31', 'Voluntary');
insert into public.membership_fees (member_id, paid_on, amount, payment_method, period_start, period_end)
values ('ff6bc9da-6554-43e6-a8c9-f53f05e7e839', '2017-01-15', 25, 'cash', '2017-01-15', '2018-01-15');
select setval('public.member_number_seq', (select max(member_number) from public.members));

insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('dafac005-5a22-4f29-9cc7-19ceadcb3080', '2026-09-07',
  'cb23d645-0ce3-4173-8f9f-f1133fb88885', null,
  'male',
  array['in_person']::public.channel[], true, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('dafac005-5a22-4f29-9cc7-19ceadcb3080', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('dafac005-5a22-4f29-9cc7-19ceadcb3080', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('dafac005-5a22-4f29-9cc7-19ceadcb3080', '2d6e2a3c-0ac7-4b97-aed2-058e3825b5ab');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('36aef8ad-7891-412d-b3f5-a9f49a7b3523', '2026-02-27',
  '6c21664d-fc1e-45f4-bf67-15c00addf791', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('36aef8ad-7891-412d-b3f5-a9f49a7b3523', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('36aef8ad-7891-412d-b3f5-a9f49a7b3523', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('36aef8ad-7891-412d-b3f5-a9f49a7b3523', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('70fde135-a752-48ae-92ce-e44899614f5e', '2026-02-27',
  '9ebfbb95-ebea-4b61-b60c-eea9d29149d1', null,
  'male',
  array['whatsapp']::public.channel[], false, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('70fde135-a752-48ae-92ce-e44899614f5e', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('70fde135-a752-48ae-92ce-e44899614f5e', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('c590533b-82b7-4df7-adb7-51ef69402bd1', '2026-10-30',
  '826b15b2-320e-4c4d-a853-ccc8d2fea75d', null,
  'male',
  array['in_person']::public.channel[], false, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('c590533b-82b7-4df7-adb7-51ef69402bd1', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('c590533b-82b7-4df7-adb7-51ef69402bd1', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('c590533b-82b7-4df7-adb7-51ef69402bd1', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('138edf1a-d1d0-4e62-958b-3ad6a11c0d91', '2026-09-10',
  '4631e7fc-5f0e-4262-9c10-e563bb33b454', null,
  'female',
  array['web']::public.channel[], true, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('138edf1a-d1d0-4e62-958b-3ad6a11c0d91', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('138edf1a-d1d0-4e62-958b-3ad6a11c0d91', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('138edf1a-d1d0-4e62-958b-3ad6a11c0d91', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('acd5009c-2aff-4486-9fcb-ee6b5af35401', '2026-08-19',
  '18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', null,
  'female',
  array['in_person']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('acd5009c-2aff-4486-9fcb-ee6b5af35401', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('acd5009c-2aff-4486-9fcb-ee6b5af35401', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('acd5009c-2aff-4486-9fcb-ee6b5af35401', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('dcc32f3a-d01c-42f9-9574-3c219858a42a', '2026-10-11',
  'fb0e073b-ed77-4a47-8501-3a8add449879', null,
  'female',
  array['phone']::public.channel[], true, false,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('dcc32f3a-d01c-42f9-9574-3c219858a42a', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('dcc32f3a-d01c-42f9-9574-3c219858a42a', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('dcc32f3a-d01c-42f9-9574-3c219858a42a', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('dcc32f3a-d01c-42f9-9574-3c219858a42a', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ad83395a-782e-4261-aa63-23311690fbe0', '2026-07-30',
  'c88bf872-9e29-4018-8f43-af2a934f7cb4', null,
  'female',
  array['web']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('ad83395a-782e-4261-aa63-23311690fbe0', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ad83395a-782e-4261-aa63-23311690fbe0', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('ad83395a-782e-4261-aa63-23311690fbe0', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('9723ded4-f66a-4f0d-8caf-271f9c40dff2', '2026-09-29',
  '4631e7fc-5f0e-4262-9c10-e563bb33b454', null,
  'female',
  array['email']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('9723ded4-f66a-4f0d-8caf-271f9c40dff2', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('9723ded4-f66a-4f0d-8caf-271f9c40dff2', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('9723ded4-f66a-4f0d-8caf-271f9c40dff2', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('88763155-df7d-4892-a575-6035189c15cb', '2026-06-03',
  '5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', null,
  'female',
  array['email']::public.channel[], false, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('88763155-df7d-4892-a575-6035189c15cb', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('88763155-df7d-4892-a575-6035189c15cb', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('98ce0a29-e64b-4fe2-9bca-4c0f479db932', '2026-10-03',
  '6fd5c0f2-0d4d-4895-b7b1-7904b70b5c5c', null,
  'female',
  array['phone']::public.channel[], false, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('98ce0a29-e64b-4fe2-9bca-4c0f479db932', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('98ce0a29-e64b-4fe2-9bca-4c0f479db932', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('b465de43-e667-4c51-8b12-63051f1d2e97', '2026-02-26',
  null, 'Hernán Pedraza Saiz',
  'female',
  array['in_person']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('b465de43-e667-4c51-8b12-63051f1d2e97', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('b465de43-e667-4c51-8b12-63051f1d2e97', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('b465de43-e667-4c51-8b12-63051f1d2e97', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('12fdc9b1-e3db-4a43-829b-35fae2f66447', '2026-10-10',
  'c05da5f1-d89c-4646-a201-72af934f1cc3', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('12fdc9b1-e3db-4a43-829b-35fae2f66447', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('12fdc9b1-e3db-4a43-829b-35fae2f66447', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('12fdc9b1-e3db-4a43-829b-35fae2f66447', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('dc297dfd-90dd-41c9-b323-4f4901806fc6', '2026-07-29',
  'cf19b0bd-f13a-401c-ac50-61bb94e9657c', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('dc297dfd-90dd-41c9-b323-4f4901806fc6', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('dc297dfd-90dd-41c9-b323-4f4901806fc6', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('dc297dfd-90dd-41c9-b323-4f4901806fc6', '0e37a8cb-483b-4fc8-920d-959cc6b39f47');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', '2026-04-29',
  '38b93691-965f-467b-b974-36c5701ae983', null,
  'female',
  array['web']::public.channel[], true, false,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('4199c280-04ae-49b4-b2c7-cd429ccc88e5', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ef6cf28e-7f05-41ca-b5e2-b25fec642e49', '2026-11-25',
  '23cade06-564f-46d9-8057-2fd8c8066ce5', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('ef6cf28e-7f05-41ca-b5e2-b25fec642e49', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ef6cf28e-7f05-41ca-b5e2-b25fec642e49', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('878dbf41-fd24-4626-9476-4e77c9932c8e', '2026-09-24',
  null, 'Samuel Ureña Tejada',
  'male',
  array['in_person']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('878dbf41-fd24-4626-9476-4e77c9932c8e', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('878dbf41-fd24-4626-9476-4e77c9932c8e', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('878dbf41-fd24-4626-9476-4e77c9932c8e', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('7d5003bf-7350-4800-acb2-01ba302eaecf', '2026-05-20',
  '7bf73e2a-cc42-4eae-bd88-41b35731be7d', null,
  'female',
  array['web']::public.channel[], true, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('7d5003bf-7350-4800-acb2-01ba302eaecf', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('7d5003bf-7350-4800-acb2-01ba302eaecf', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('d9cb14ee-34fe-43e5-8cb5-75a38e1c48b8', '2026-06-09',
  'e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', null,
  'female',
  array['web']::public.channel[], true, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('d9cb14ee-34fe-43e5-8cb5-75a38e1c48b8', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('d9cb14ee-34fe-43e5-8cb5-75a38e1c48b8', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('d9cb14ee-34fe-43e5-8cb5-75a38e1c48b8', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('3593be01-9d05-415c-92b6-d09e3b303c87', '2026-02-27',
  null, 'Laura Lira Velasco',
  'female',
  array['email']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('3593be01-9d05-415c-92b6-d09e3b303c87', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('3593be01-9d05-415c-92b6-d09e3b303c87', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('3593be01-9d05-415c-92b6-d09e3b303c87', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('f17bc718-407e-4287-a7c4-d8fd87ebf840', '2026-10-02',
  '49f4ff71-7456-4a84-8802-9a17a946e92f', null,
  'female',
  array['whatsapp']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('f17bc718-407e-4287-a7c4-d8fd87ebf840', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('f17bc718-407e-4287-a7c4-d8fd87ebf840', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2bdea7aa-34eb-4306-9cf0-9a0c2f7510ee', '2026-08-04',
  null, 'Lucas Segovia Guillén',
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('2bdea7aa-34eb-4306-9cf0-9a0c2f7510ee', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2bdea7aa-34eb-4306-9cf0-9a0c2f7510ee', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('2bdea7aa-34eb-4306-9cf0-9a0c2f7510ee', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('97457c11-c954-492b-aa58-2088bad567ff', '2026-06-30',
  null, 'Sra. María del Carmen Rubio Zarate',
  'female',
  array['web']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('97457c11-c954-492b-aa58-2088bad567ff', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('97457c11-c954-492b-aa58-2088bad567ff', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('97457c11-c954-492b-aa58-2088bad567ff', '2d6e2a3c-0ac7-4b97-aed2-058e3825b5ab');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('48ee6979-6004-44f5-952f-5d78352fdbb8', '2026-09-09',
  'c174d597-faf4-47d8-8f90-e00edbd3700f', null,
  'female',
  array['in_person']::public.channel[], false, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('48ee6979-6004-44f5-952f-5d78352fdbb8', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('48ee6979-6004-44f5-952f-5d78352fdbb8', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('48ee6979-6004-44f5-952f-5d78352fdbb8', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('3869c150-9387-4b25-992b-e390afbfdc81', '2026-06-19',
  '5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', null,
  'female',
  array['in_person']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('3869c150-9387-4b25-992b-e390afbfdc81', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('3869c150-9387-4b25-992b-e390afbfdc81', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('5713af34-00da-4918-9dea-9033d45164fa', '2026-01-27',
  '9ebfbb95-ebea-4b61-b60c-eea9d29149d1', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('5713af34-00da-4918-9dea-9033d45164fa', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('5713af34-00da-4918-9dea-9033d45164fa', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('5713af34-00da-4918-9dea-9033d45164fa', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('5713af34-00da-4918-9dea-9033d45164fa', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1948470e-b5f1-4396-963e-07b47c46e560', '2026-08-14',
  '4de3c974-17b3-4d8e-a556-aaf6e4e8653a', null,
  'female',
  array['in_person']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('1948470e-b5f1-4396-963e-07b47c46e560', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1948470e-b5f1-4396-963e-07b47c46e560', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('1948470e-b5f1-4396-963e-07b47c46e560', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('165cd9e8-cec4-4de4-acf3-5da4f57c36ad', '2026-09-17',
  '8f592115-4274-43f7-b067-334876c5f5b4', null,
  'female',
  array['in_person']::public.channel[], true, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('165cd9e8-cec4-4de4-acf3-5da4f57c36ad', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('165cd9e8-cec4-4de4-acf3-5da4f57c36ad', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('53652c36-98e7-4126-916c-fe12195fd0e5', '2026-03-23',
  null, 'David Altamirano Luevano',
  'female',
  array['whatsapp']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('53652c36-98e7-4126-916c-fe12195fd0e5', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('53652c36-98e7-4126-916c-fe12195fd0e5', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('60689b04-000d-44b9-ae1b-8f31a9f88cf1', '2026-07-07',
  null, 'Esperanza Nava Carbajal',
  'female',
  array['email']::public.channel[], false, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('60689b04-000d-44b9-ae1b-8f31a9f88cf1', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('60689b04-000d-44b9-ae1b-8f31a9f88cf1', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('60689b04-000d-44b9-ae1b-8f31a9f88cf1', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6ce12bce-84f5-4594-bc99-5261ca5f85b2', '2026-11-18',
  '1b800083-be4d-4869-a810-c0cc84fd5cd7', null,
  'female',
  array['email']::public.channel[], false, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('6ce12bce-84f5-4594-bc99-5261ca5f85b2', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6ce12bce-84f5-4594-bc99-5261ca5f85b2', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('5fd6d1d9-d636-4dfa-ba46-30f24e8a3660', '2026-06-16',
  null, 'Jerónimo Fuentes Ruíz',
  'female',
  array['in_person']::public.channel[], false, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('5fd6d1d9-d636-4dfa-ba46-30f24e8a3660', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('5fd6d1d9-d636-4dfa-ba46-30f24e8a3660', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('5fd6d1d9-d636-4dfa-ba46-30f24e8a3660', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('46f0c237-8b64-4db7-b65c-c98b06e44f9c', '2026-01-12',
  null, 'Alfredo Murillo Gallardo',
  'female',
  array['in_person']::public.channel[], false, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('46f0c237-8b64-4db7-b65c-c98b06e44f9c', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('46f0c237-8b64-4db7-b65c-c98b06e44f9c', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('b5adec00-0016-4169-a1ed-b9223f4220ba', '2026-01-19',
  'd09e232d-354c-4af4-a81d-f0f9f4321112', null,
  'female',
  array['in_person']::public.channel[], false, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('b5adec00-0016-4169-a1ed-b9223f4220ba', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('b5adec00-0016-4169-a1ed-b9223f4220ba', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6eebe821-2246-4cae-9710-8688b6802bfe', '2026-05-12',
  'b2c53778-b1e8-45b7-9324-737af618afa3', null,
  'female',
  array['in_person']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('6eebe821-2246-4cae-9710-8688b6802bfe', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6eebe821-2246-4cae-9710-8688b6802bfe', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('6eebe821-2246-4cae-9710-8688b6802bfe', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('d5c88858-627c-4dca-b377-0a8b25f14fc1', '2026-08-02',
  'a39aad92-119a-4d6f-9261-d79d6ca0719c', null,
  'female',
  array['in_person']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('d5c88858-627c-4dca-b377-0a8b25f14fc1', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('d5c88858-627c-4dca-b377-0a8b25f14fc1', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', '2026-10-18',
  'a73cfc5f-4bdc-4990-8427-4baa3cf0cf51', null,
  'female',
  array['phone']::public.channel[], false, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('1a9ba7fe-6e27-422f-a9fe-e603e691af83', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('44e46542-c9d7-4969-b534-2d086af57baa', '2026-10-30',
  '4de3c974-17b3-4d8e-a556-aaf6e4e8653a', null,
  'female',
  array['email']::public.channel[], false, false,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('44e46542-c9d7-4969-b534-2d086af57baa', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('44e46542-c9d7-4969-b534-2d086af57baa', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('44e46542-c9d7-4969-b534-2d086af57baa', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('44e46542-c9d7-4969-b534-2d086af57baa', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('44e46542-c9d7-4969-b534-2d086af57baa', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2f5ee857-5f99-4630-a5bd-81b5cfc23c19', '2026-06-24',
  null, 'Marcela Casas Ibarra',
  'female',
  array['phone']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('2f5ee857-5f99-4630-a5bd-81b5cfc23c19', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2f5ee857-5f99-4630-a5bd-81b5cfc23c19', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4fe71e6e-a435-4c30-b4db-28303ca019dc', '2026-01-24',
  '38b93691-965f-467b-b974-36c5701ae983', null,
  'female',
  array['in_person']::public.channel[], true, true,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('4fe71e6e-a435-4c30-b4db-28303ca019dc', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4fe71e6e-a435-4c30-b4db-28303ca019dc', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('7935f415-af80-407c-ab27-28ee0489ca92', '2026-01-10',
  'd62945e8-c172-453d-815f-35b886eb8ce7', null,
  'female',
  array['phone']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('7935f415-af80-407c-ab27-28ee0489ca92', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('7935f415-af80-407c-ab27-28ee0489ca92', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('7935f415-af80-407c-ab27-28ee0489ca92', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('7935f415-af80-407c-ab27-28ee0489ca92', '0e37a8cb-483b-4fc8-920d-959cc6b39f47');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', '2026-03-20',
  'd5587030-0bef-456a-91fa-752e5d14d8b1', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('028028ad-38f9-4eb4-b7a2-2307e3d99666', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ab063c89-bcff-4cfc-ad93-52c305474ec9', '2026-06-16',
  '7418bf5d-92cf-4253-a78c-6a5024eae880', null,
  'female',
  array['email']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('ab063c89-bcff-4cfc-ad93-52c305474ec9', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ab063c89-bcff-4cfc-ad93-52c305474ec9', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('ab063c89-bcff-4cfc-ad93-52c305474ec9', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('90528529-0a5f-4cad-9234-64402fc7258a', '2026-11-09',
  'cb23d645-0ce3-4173-8f9f-f1133fb88885', null,
  'female',
  array['email']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('90528529-0a5f-4cad-9234-64402fc7258a', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('90528529-0a5f-4cad-9234-64402fc7258a', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('90528529-0a5f-4cad-9234-64402fc7258a', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('5aebb14e-854d-4138-9d24-0ab30718a6f4', '2026-02-03',
  null, 'Gilberto Benavídez Alejandro',
  'male',
  array['phone']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('5aebb14e-854d-4138-9d24-0ab30718a6f4', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('5aebb14e-854d-4138-9d24-0ab30718a6f4', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('5aebb14e-854d-4138-9d24-0ab30718a6f4', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('faf3b362-f15f-4103-bcef-1761ffe961a0', '2026-08-11',
  'db074021-bfe4-4114-9382-7460246e1d22', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('faf3b362-f15f-4103-bcef-1761ffe961a0', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('faf3b362-f15f-4103-bcef-1761ffe961a0', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2dee4c46-de29-4746-a6cb-9689071223d6', '2026-09-28',
  '4de3c974-17b3-4d8e-a556-aaf6e4e8653a', null,
  'female',
  array['phone']::public.channel[], true, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('2dee4c46-de29-4746-a6cb-9689071223d6', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2dee4c46-de29-4746-a6cb-9689071223d6', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('2dee4c46-de29-4746-a6cb-9689071223d6', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('2dee4c46-de29-4746-a6cb-9689071223d6', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('301d286a-879c-4804-a769-770ac6e1857e', '2026-07-09',
  'b5c370d3-645e-4ec9-aa18-a78b2be20336', null,
  'female',
  array['email']::public.channel[], false, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('301d286a-879c-4804-a769-770ac6e1857e', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('301d286a-879c-4804-a769-770ac6e1857e', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('301d286a-879c-4804-a769-770ac6e1857e', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('d57d089d-afe1-4817-87aa-a91ee4b268c5', '2026-01-21',
  '7e05b478-35f7-4069-b45f-76bc8837c306', null,
  'female',
  array['in_person']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('d57d089d-afe1-4817-87aa-a91ee4b268c5', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('d57d089d-afe1-4817-87aa-a91ee4b268c5', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('d57d089d-afe1-4817-87aa-a91ee4b268c5', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('34cc3a2a-d748-443d-afe4-5bee07183573', '2026-01-15',
  'a39aad92-119a-4d6f-9261-d79d6ca0719c', null,
  'female',
  array['in_person']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('34cc3a2a-d748-443d-afe4-5bee07183573', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('34cc3a2a-d748-443d-afe4-5bee07183573', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4dac1844-d46e-4026-8fb4-9b9c3f1b744b', '2026-11-03',
  '7e05b478-35f7-4069-b45f-76bc8837c306', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('4dac1844-d46e-4026-8fb4-9b9c3f1b744b', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4dac1844-d46e-4026-8fb4-9b9c3f1b744b', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('4dac1844-d46e-4026-8fb4-9b9c3f1b744b', '20cc3688-2410-4982-839e-f209556c065c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ced0a31c-8e03-47db-a81c-4a78c44e24ba', '2026-09-07',
  '6c21664d-fc1e-45f4-bf67-15c00addf791', null,
  'female',
  array['email']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('ced0a31c-8e03-47db-a81c-4a78c44e24ba', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ced0a31c-8e03-47db-a81c-4a78c44e24ba', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('ced0a31c-8e03-47db-a81c-4a78c44e24ba', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('25433c03-2e2d-4fdb-91e7-1dbadf623068', '2026-06-10',
  'ef211224-b7a0-405c-bd67-e3fa77b2c168', null,
  'male',
  array['web']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('25433c03-2e2d-4fdb-91e7-1dbadf623068', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('25433c03-2e2d-4fdb-91e7-1dbadf623068', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('a15e0e67-a507-44f9-92a1-0e757fbf9eca', '2026-09-01',
  'd09e232d-354c-4af4-a81d-f0f9f4321112', null,
  'male',
  array['email']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('a15e0e67-a507-44f9-92a1-0e757fbf9eca', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('a15e0e67-a507-44f9-92a1-0e757fbf9eca', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('e84366a1-7209-47dc-ae0d-7c21cbda9607', '2026-06-23',
  'fa8e28f6-1435-461c-b9db-0984d7827f4b', null,
  'male',
  array['in_person']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('e84366a1-7209-47dc-ae0d-7c21cbda9607', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('e84366a1-7209-47dc-ae0d-7c21cbda9607', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('e84366a1-7209-47dc-ae0d-7c21cbda9607', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1cce953b-b7fb-41c7-b336-61fc487a278e', '2026-04-15',
  '5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', null,
  'female',
  array['email']::public.channel[], true, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('1cce953b-b7fb-41c7-b336-61fc487a278e', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1cce953b-b7fb-41c7-b336-61fc487a278e', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('1cce953b-b7fb-41c7-b336-61fc487a278e', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', '2026-08-27',
  null, 'Sra. María de los Ángeles Jáquez Cavazos',
  'female',
  array['email']::public.channel[], false, false,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('18c0d97f-1a0d-4d97-a880-e0b7a8003931', '0e37a8cb-483b-4fc8-920d-959cc6b39f47');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', '2026-02-01',
  '38b93691-965f-467b-b974-36c5701ae983', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('edbeec8d-bb32-4b2f-a4f8-782da0ad14b3', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('c7f330a7-515e-4d7d-89af-ea760db0f250', '2026-06-05',
  '4de3c974-17b3-4d8e-a556-aaf6e4e8653a', null,
  'male',
  array['whatsapp']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('c7f330a7-515e-4d7d-89af-ea760db0f250', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('c7f330a7-515e-4d7d-89af-ea760db0f250', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('c7f330a7-515e-4d7d-89af-ea760db0f250', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('e1257958-e176-400c-9f4a-9d1676b79256', '2026-06-09',
  '826b15b2-320e-4c4d-a853-ccc8d2fea75d', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('e1257958-e176-400c-9f4a-9d1676b79256', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('e1257958-e176-400c-9f4a-9d1676b79256', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('e1257958-e176-400c-9f4a-9d1676b79256', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('466cac9b-05d9-449e-af37-6cebd50c65e5', '2026-07-25',
  null, 'Mayte Reyes Nava',
  'female',
  array['whatsapp']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('466cac9b-05d9-449e-af37-6cebd50c65e5', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('466cac9b-05d9-449e-af37-6cebd50c65e5', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('466cac9b-05d9-449e-af37-6cebd50c65e5', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('466cac9b-05d9-449e-af37-6cebd50c65e5', '2d6e2a3c-0ac7-4b97-aed2-058e3825b5ab');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('053ff017-abb2-45a6-95d6-26a2f3750fbd', '2026-01-07',
  '7e05b478-35f7-4069-b45f-76bc8837c306', null,
  'female',
  array['in_person']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('053ff017-abb2-45a6-95d6-26a2f3750fbd', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('053ff017-abb2-45a6-95d6-26a2f3750fbd', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('053ff017-abb2-45a6-95d6-26a2f3750fbd', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('9c463fe7-c61c-4e68-b4f0-22887183af64', '2026-11-18',
  '1b800083-be4d-4869-a810-c0cc84fd5cd7', null,
  'female',
  array['web']::public.channel[], true, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('9c463fe7-c61c-4e68-b4f0-22887183af64', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('9c463fe7-c61c-4e68-b4f0-22887183af64', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8367ba97-3388-492b-9dd3-338718163256', '2026-07-06',
  null, 'Lola Hernández Polanco',
  'female',
  array['whatsapp']::public.channel[], false, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('8367ba97-3388-492b-9dd3-338718163256', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8367ba97-3388-492b-9dd3-338718163256', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('24995772-c945-46a2-a2cf-4a64d7c8b43d', '2026-05-02',
  'd09e232d-354c-4af4-a81d-f0f9f4321112', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('24995772-c945-46a2-a2cf-4a64d7c8b43d', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('24995772-c945-46a2-a2cf-4a64d7c8b43d', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('24995772-c945-46a2-a2cf-4a64d7c8b43d', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2001cdb9-d944-4265-8ffd-5470991d7510', '2026-10-17',
  null, 'José Emilio Jaramillo Limón',
  'female',
  array['phone']::public.channel[], true, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('2001cdb9-d944-4265-8ffd-5470991d7510', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2001cdb9-d944-4265-8ffd-5470991d7510', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('2001cdb9-d944-4265-8ffd-5470991d7510', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', '2026-05-28',
  'd09e232d-354c-4af4-a81d-f0f9f4321112', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('93dd8bf4-2a6a-4d3b-aa6b-7bead728eef5', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ad6c66ee-f346-460b-a13e-8dea9656646b', '2026-11-27',
  'c88bf872-9e29-4018-8f43-af2a934f7cb4', null,
  'male',
  array['in_person']::public.channel[], false, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('ad6c66ee-f346-460b-a13e-8dea9656646b', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ad6c66ee-f346-460b-a13e-8dea9656646b', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('78ed0e59-cae2-42e7-9967-d563995fb832', '2026-02-08',
  'd5587030-0bef-456a-91fa-752e5d14d8b1', null,
  'female',
  array['phone']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('78ed0e59-cae2-42e7-9967-d563995fb832', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('78ed0e59-cae2-42e7-9967-d563995fb832', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('92556cfc-7197-4724-87c4-3b2660430c1e', '2026-07-21',
  '4631e7fc-5f0e-4262-9c10-e563bb33b454', null,
  'female',
  array['web']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('92556cfc-7197-4724-87c4-3b2660430c1e', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('92556cfc-7197-4724-87c4-3b2660430c1e', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('92556cfc-7197-4724-87c4-3b2660430c1e', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('92556cfc-7197-4724-87c4-3b2660430c1e', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', '2026-02-06',
  'ef211224-b7a0-405c-bd67-e3fa77b2c168', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('c9a9a205-8c34-401f-a1c6-4344ce53d3e4', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6993cb15-080b-4236-ac60-9d89d5861f21', '2026-01-09',
  null, 'José Zamudio Quintanilla',
  'female',
  array['email']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('6993cb15-080b-4236-ac60-9d89d5861f21', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6993cb15-080b-4236-ac60-9d89d5861f21', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('6993cb15-080b-4236-ac60-9d89d5861f21', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('6993cb15-080b-4236-ac60-9d89d5861f21', '20cc3688-2410-4982-839e-f209556c065c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('6993cb15-080b-4236-ac60-9d89d5861f21', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', '2026-07-01',
  '39b41e56-9f0e-4756-8e4d-3b8fcd48932d', null,
  'female',
  array['email']::public.channel[], false, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('0da0bcdd-a1e4-442e-bfe5-c32aac2131c2', '2d6e2a3c-0ac7-4b97-aed2-058e3825b5ab');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('81db9345-ed81-42f0-b4dc-ad82c172667c', '2026-03-22',
  '7e05b478-35f7-4069-b45f-76bc8837c306', null,
  'female',
  array['phone']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('81db9345-ed81-42f0-b4dc-ad82c172667c', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('81db9345-ed81-42f0-b4dc-ad82c172667c', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('81db9345-ed81-42f0-b4dc-ad82c172667c', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('81db9345-ed81-42f0-b4dc-ad82c172667c', '2d6e2a3c-0ac7-4b97-aed2-058e3825b5ab');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('11fbb72a-bb57-42fd-9a0c-a0d826d1d5b3', '2026-11-24',
  '6c21664d-fc1e-45f4-bf67-15c00addf791', null,
  'female',
  array['email']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('11fbb72a-bb57-42fd-9a0c-a0d826d1d5b3', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('11fbb72a-bb57-42fd-9a0c-a0d826d1d5b3', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('11fbb72a-bb57-42fd-9a0c-a0d826d1d5b3', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', '2026-11-03',
  'fb0e073b-ed77-4a47-8501-3a8add449879', null,
  'female',
  array['email']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('11e67092-e4c8-4afa-bdd7-58b5fd7e4e6d', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('9b325025-4d3f-4714-93af-ec2da69465d1', '2026-01-15',
  null, 'Sr. Hugo Cerda Bermúdez',
  'female',
  array['phone']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('9b325025-4d3f-4714-93af-ec2da69465d1', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('9b325025-4d3f-4714-93af-ec2da69465d1', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('9b325025-4d3f-4714-93af-ec2da69465d1', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('9b325025-4d3f-4714-93af-ec2da69465d1', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('90a57b40-2190-45a7-8044-7408851e5adb', '2026-06-27',
  '49f4ff71-7456-4a84-8802-9a17a946e92f', null,
  'female',
  array['web']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('90a57b40-2190-45a7-8044-7408851e5adb', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('90a57b40-2190-45a7-8044-7408851e5adb', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('90a57b40-2190-45a7-8044-7408851e5adb', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('0ff50234-b2e6-461f-8fa7-fde60dc8b348', '2026-08-07',
  'e235bb6f-b6d2-4cb9-a406-4fc109a0aab7', null,
  'female',
  array['whatsapp']::public.channel[], false, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('0ff50234-b2e6-461f-8fa7-fde60dc8b348', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('0ff50234-b2e6-461f-8fa7-fde60dc8b348', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('0ff50234-b2e6-461f-8fa7-fde60dc8b348', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8719352b-924a-4f3f-a088-9d530d83e989', '2026-01-03',
  '18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('8719352b-924a-4f3f-a088-9d530d83e989', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8719352b-924a-4f3f-a088-9d530d83e989', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('8719352b-924a-4f3f-a088-9d530d83e989', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('db9aac25-6759-4772-9815-76eac5cae4de', '2026-07-16',
  null, 'Rafael Guardado Meraz',
  'female',
  array['email']::public.channel[], true, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('db9aac25-6759-4772-9815-76eac5cae4de', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('db9aac25-6759-4772-9815-76eac5cae4de', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('db9aac25-6759-4772-9815-76eac5cae4de', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('db9aac25-6759-4772-9815-76eac5cae4de', '0e37a8cb-483b-4fc8-920d-959cc6b39f47');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('59529551-dcdf-40c1-a74a-7438405446e6', '2026-10-03',
  'cb23d645-0ce3-4173-8f9f-f1133fb88885', null,
  'male',
  array['email']::public.channel[], false, true,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('59529551-dcdf-40c1-a74a-7438405446e6', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('59529551-dcdf-40c1-a74a-7438405446e6', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('59529551-dcdf-40c1-a74a-7438405446e6', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('54fbfc96-672d-402d-857e-93d969019836', '2026-02-17',
  'c05da5f1-d89c-4646-a201-72af934f1cc3', null,
  'female',
  array['in_person']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('54fbfc96-672d-402d-857e-93d969019836', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('54fbfc96-672d-402d-857e-93d969019836', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('54fbfc96-672d-402d-857e-93d969019836', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('9a2098ef-0e23-431e-aca5-32861a200a1e', '2026-05-08',
  '6c21664d-fc1e-45f4-bf67-15c00addf791', null,
  'female',
  array['in_person']::public.channel[], false, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('9a2098ef-0e23-431e-aca5-32861a200a1e', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('9a2098ef-0e23-431e-aca5-32861a200a1e', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4848e97b-3914-42c7-b1a4-64280205315e', '2026-07-08',
  '18b3c1c9-9fe0-4af6-8acc-6b6b8259ef53', null,
  'male',
  array['in_person']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('4848e97b-3914-42c7-b1a4-64280205315e', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4848e97b-3914-42c7-b1a4-64280205315e', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ec87b06e-079e-4126-be53-8e55f406980a', '2026-07-01',
  'd5587030-0bef-456a-91fa-752e5d14d8b1', null,
  'female',
  array['phone']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('ec87b06e-079e-4126-be53-8e55f406980a', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ec87b06e-079e-4126-be53-8e55f406980a', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('ec87b06e-079e-4126-be53-8e55f406980a', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('ec87b06e-079e-4126-be53-8e55f406980a', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('133bccc9-9358-4477-8a17-c309be249b47', '2026-10-11',
  'fa8e28f6-1435-461c-b9db-0984d7827f4b', null,
  'female',
  array['web']::public.channel[], true, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('133bccc9-9358-4477-8a17-c309be249b47', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('133bccc9-9358-4477-8a17-c309be249b47', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('78bc8deb-541c-4eb4-9961-89784b2f9793', '2026-10-17',
  null, 'Pío Candelaria Lebrón',
  'female',
  array['phone']::public.channel[], false, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('78bc8deb-541c-4eb4-9961-89784b2f9793', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('78bc8deb-541c-4eb4-9961-89784b2f9793', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('78bc8deb-541c-4eb4-9961-89784b2f9793', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('78bc8deb-541c-4eb4-9961-89784b2f9793', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('456ff77c-0438-49a5-a798-8d761eec6ff8', '2026-04-17',
  'd5587030-0bef-456a-91fa-752e5d14d8b1', null,
  'female',
  array['phone']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('456ff77c-0438-49a5-a798-8d761eec6ff8', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('456ff77c-0438-49a5-a798-8d761eec6ff8', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('456ff77c-0438-49a5-a798-8d761eec6ff8', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1321ef08-61d2-4f73-994e-b74b5540a6ee', '2026-03-20',
  '5d2d0bb2-1ad1-4494-b6ae-f0aa6c76941c', null,
  'female',
  array['phone']::public.channel[], false, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('1321ef08-61d2-4f73-994e-b74b5540a6ee', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1321ef08-61d2-4f73-994e-b74b5540a6ee', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('1321ef08-61d2-4f73-994e-b74b5540a6ee', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', '2026-08-25',
  'ae2e3e98-0e24-4ed7-afe7-057afb6fee9c', null,
  'female',
  array['in_person']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('d03a5f67-54b1-4d19-801c-e5f263a70dfc', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('2c036c65-efe3-42b7-a03f-d97c5d906f56', '2026-02-23',
  '66336591-2405-428d-accd-31d03585af2a', null,
  'female',
  array['web']::public.channel[], true, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('2c036c65-efe3-42b7-a03f-d97c5d906f56', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('2c036c65-efe3-42b7-a03f-d97c5d906f56', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('2c036c65-efe3-42b7-a03f-d97c5d906f56', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('1031fdeb-4c23-41e9-83f8-7477ba67a8a1', '2026-11-26',
  '7418bf5d-92cf-4253-a78c-6a5024eae880', null,
  'female',
  array['phone']::public.channel[], false, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('1031fdeb-4c23-41e9-83f8-7477ba67a8a1', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('1031fdeb-4c23-41e9-83f8-7477ba67a8a1', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('1031fdeb-4c23-41e9-83f8-7477ba67a8a1', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('91ebe046-205f-4452-a480-4005887de6ae', '2026-06-04',
  'b385129d-12c4-4091-8a1e-2d6b19beeecb', null,
  'female',
  array['web']::public.channel[], true, false,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('91ebe046-205f-4452-a480-4005887de6ae', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('91ebe046-205f-4452-a480-4005887de6ae', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('91ebe046-205f-4452-a480-4005887de6ae', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('e5b32535-2320-4fb2-a1a4-74efadfb2bb4', '2026-06-02',
  'a39aad92-119a-4d6f-9261-d79d6ca0719c', null,
  'female',
  array['in_person']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('e5b32535-2320-4fb2-a1a4-74efadfb2bb4', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('e5b32535-2320-4fb2-a1a4-74efadfb2bb4', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('e5b32535-2320-4fb2-a1a4-74efadfb2bb4', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8297cc29-d6f1-4c80-954b-9879ed3329d0', '2026-05-20',
  null, 'Ana Luisa Murillo Esquivel',
  'female',
  array['email']::public.channel[], false, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('8297cc29-d6f1-4c80-954b-9879ed3329d0', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8297cc29-d6f1-4c80-954b-9879ed3329d0', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('8297cc29-d6f1-4c80-954b-9879ed3329d0', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('fae44d66-acb0-4ecd-a91e-c295b921d35e', '2026-05-23',
  'fb0e073b-ed77-4a47-8501-3a8add449879', null,
  'male',
  array['phone']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('fae44d66-acb0-4ecd-a91e-c295b921d35e', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('fae44d66-acb0-4ecd-a91e-c295b921d35e', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('fae44d66-acb0-4ecd-a91e-c295b921d35e', '0e37a8cb-483b-4fc8-920d-959cc6b39f47');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4670370e-7a88-47a2-b36f-4dedb39b7391', '2026-10-29',
  null, 'Lucía Terrazas Colón',
  'male',
  array['web']::public.channel[], true, true,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('4670370e-7a88-47a2-b36f-4dedb39b7391', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4670370e-7a88-47a2-b36f-4dedb39b7391', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('4670370e-7a88-47a2-b36f-4dedb39b7391', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('42c8116c-3f95-4799-b33f-58b7db1b8030', '2026-01-24',
  'c174d597-faf4-47d8-8f90-e00edbd3700f', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  false, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('42c8116c-3f95-4799-b33f-58b7db1b8030', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('42c8116c-3f95-4799-b33f-58b7db1b8030', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('04496d17-c241-48fc-86d1-9eeed0769f31', '2026-07-17',
  'd62945e8-c172-453d-815f-35b886eb8ce7', null,
  'female',
  array['in_person']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('04496d17-c241-48fc-86d1-9eeed0769f31', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('04496d17-c241-48fc-86d1-9eeed0769f31', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('04496d17-c241-48fc-86d1-9eeed0769f31', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('72cf7ed8-65ac-4e4e-b3c4-686e445540e6', '2026-06-25',
  null, 'Marcos Chacón Saldivar',
  'female',
  array['in_person']::public.channel[], true, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('72cf7ed8-65ac-4e4e-b3c4-686e445540e6', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('72cf7ed8-65ac-4e4e-b3c4-686e445540e6', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('72cf7ed8-65ac-4e4e-b3c4-686e445540e6', '20cc3688-2410-4982-839e-f209556c065c');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('84e34a68-a339-4422-8f13-6cd221b44701', '2026-05-15',
  '4de3c974-17b3-4d8e-a556-aaf6e4e8653a', null,
  'female',
  array['phone']::public.channel[], true, false,
  true, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('84e34a68-a339-4422-8f13-6cd221b44701', 'Information about summer school grants.');
insert into public.assistance_record_tags (record_id, tag_id) values ('84e34a68-a339-4422-8f13-6cd221b44701', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('84e34a68-a339-4422-8f13-6cd221b44701', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8f5a6b0c-be9b-4d4a-845c-6f44eec51239', '2026-05-30',
  '66336591-2405-428d-accd-31d03585af2a', null,
  'female',
  array['whatsapp']::public.channel[], true, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('8f5a6b0c-be9b-4d4a-845c-6f44eec51239', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8f5a6b0c-be9b-4d4a-845c-6f44eec51239', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('a603e622-4b79-449e-a726-c63814b49844', '2026-06-11',
  'd09e232d-354c-4af4-a81d-f0f9f4321112', null,
  'male',
  array['phone']::public.channel[], true, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('a603e622-4b79-449e-a726-c63814b49844', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('a603e622-4b79-449e-a726-c63814b49844', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('a603e622-4b79-449e-a726-c63814b49844', '0e37a8cb-483b-4fc8-920d-959cc6b39f47');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('5e8b1314-5c49-47e9-a589-2f958222c409', '2026-07-19',
  'a39aad92-119a-4d6f-9261-d79d6ca0719c', null,
  'female',
  array['web']::public.channel[], false, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('5e8b1314-5c49-47e9-a589-2f958222c409', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('5e8b1314-5c49-47e9-a589-2f958222c409', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('5e8b1314-5c49-47e9-a589-2f958222c409', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('945c8af5-d900-48e9-9258-35b4ed7da86e', '2026-02-22',
  'c174d597-faf4-47d8-8f90-e00edbd3700f', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('945c8af5-d900-48e9-9258-35b4ed7da86e', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('945c8af5-d900-48e9-9258-35b4ed7da86e', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_tags (record_id, tag_id) values ('945c8af5-d900-48e9-9258-35b4ed7da86e', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', '2026-06-05',
  null, 'Benito Enríquez Toledo',
  'female',
  array['phone']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', '20cc3688-2410-4982-839e-f209556c065c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('8e4ffdcd-b9cb-40cb-9f6b-1f77f5c2b2e1', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('43833da1-9f53-4b64-8b7f-ba278b7be514', '2026-11-17',
  'ae2e3e98-0e24-4ed7-afe7-057afb6fee9c', null,
  'female',
  array['whatsapp']::public.channel[], false, false,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('43833da1-9f53-4b64-8b7f-ba278b7be514', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('43833da1-9f53-4b64-8b7f-ba278b7be514', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('43833da1-9f53-4b64-8b7f-ba278b7be514', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('fff51d71-ea1e-4338-919c-b4947685f487', '2026-10-02',
  null, 'Pío Torres Martínez',
  'female',
  array['web']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('fff51d71-ea1e-4338-919c-b4947685f487', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('fff51d71-ea1e-4338-919c-b4947685f487', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('fff51d71-ea1e-4338-919c-b4947685f487', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ceee8363-36b7-4326-b565-10597b02fe85', '2026-08-12',
  '7418bf5d-92cf-4253-a78c-6a5024eae880', null,
  'female',
  array['phone']::public.channel[], false, false,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('ceee8363-36b7-4326-b565-10597b02fe85', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ceee8363-36b7-4326-b565-10597b02fe85', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('ceee8363-36b7-4326-b565-10597b02fe85', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('ceee8363-36b7-4326-b565-10597b02fe85', '0e37a8cb-483b-4fc8-920d-959cc6b39f47');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('28f53051-29fd-4767-921a-8e2721bbda05', '2026-04-02',
  null, 'Rocío Vallejo Varela',
  'female',
  array['in_person']::public.channel[], true, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('28f53051-29fd-4767-921a-8e2721bbda05', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('28f53051-29fd-4767-921a-8e2721bbda05', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('28f53051-29fd-4767-921a-8e2721bbda05', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6d8d09d4-f617-4e5d-902b-58c8da399679', '2026-03-09',
  'ae2e3e98-0e24-4ed7-afe7-057afb6fee9c', null,
  'male',
  array['in_person']::public.channel[], false, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('6d8d09d4-f617-4e5d-902b-58c8da399679', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6d8d09d4-f617-4e5d-902b-58c8da399679', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4da6c06e-da02-47b4-8f09-277ed486cb4c', '2026-03-05',
  '7bf73e2a-cc42-4eae-bd88-41b35731be7d', null,
  'female',
  array['phone']::public.channel[], true, true,
  false, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('4da6c06e-da02-47b4-8f09-277ed486cb4c', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4da6c06e-da02-47b4-8f09-277ed486cb4c', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('4da6c06e-da02-47b4-8f09-277ed486cb4c', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('4145f832-f6fe-40a6-aadb-b2f01494f37e', '2026-08-21',
  'b385129d-12c4-4091-8a1e-2d6b19beeecb', null,
  'female',
  array['email']::public.channel[], false, true,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('4145f832-f6fe-40a6-aadb-b2f01494f37e', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('4145f832-f6fe-40a6-aadb-b2f01494f37e', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
insert into public.assistance_record_tags (record_id, tag_id) values ('4145f832-f6fe-40a6-aadb-b2f01494f37e', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('4145f832-f6fe-40a6-aadb-b2f01494f37e', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('223abedf-c2e8-4c19-97d0-7356c3b41f8c', '2026-02-12',
  'd8692b28-dd03-4e1b-b3bd-4c5a480e2ab7', null,
  'female',
  array['whatsapp']::public.channel[], true, false,
  false, true, false);
insert into public.assistance_record_private (record_id, procedures) values ('223abedf-c2e8-4c19-97d0-7356c3b41f8c', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('223abedf-c2e8-4c19-97d0-7356c3b41f8c', 'a3cfff14-d62b-4568-a27d-27e0d0871b8d');
insert into public.assistance_record_tags (record_id, tag_id) values ('223abedf-c2e8-4c19-97d0-7356c3b41f8c', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('223abedf-c2e8-4c19-97d0-7356c3b41f8c', '0e37a8cb-483b-4fc8-920d-959cc6b39f47');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('6e696a4c-ba67-4685-bc3a-af0d1738dd76', '2026-02-15',
  null, 'Emilia Robles Pelayo',
  'female',
  array['whatsapp']::public.channel[], true, true,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('6e696a4c-ba67-4685-bc3a-af0d1738dd76', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('6e696a4c-ba67-4685-bc3a-af0d1738dd76', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('ea485e8f-266a-4246-8f3f-5380ff22be27', '2026-10-24',
  null, 'Hermenegildo Grijalva Burgos',
  'female',
  array['in_person']::public.channel[], false, false,
  true, true, true);
insert into public.assistance_record_private (record_id, procedures) values ('ea485e8f-266a-4246-8f3f-5380ff22be27', 'Guidance on tax deductions for single-parent families.');
insert into public.assistance_record_tags (record_id, tag_id) values ('ea485e8f-266a-4246-8f3f-5380ff22be27', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('ea485e8f-266a-4246-8f3f-5380ff22be27', '4d8cc28f-2bed-4157-8040-c52089ac9fcc');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('c6d3c7a1-06f1-40de-8ad3-814883af2d4b', '2026-04-20',
  'db074021-bfe4-4114-9382-7460246e1d22', null,
  'female',
  array['in_person']::public.channel[], true, false,
  true, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('c6d3c7a1-06f1-40de-8ad3-814883af2d4b', 'Enrolment in employment training courses.');
insert into public.assistance_record_tags (record_id, tag_id) values ('c6d3c7a1-06f1-40de-8ad3-814883af2d4b', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('c6d3c7a1-06f1-40de-8ad3-814883af2d4b', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('c6d3c7a1-06f1-40de-8ad3-814883af2d4b', 'cd0172dc-7dbd-4579-937c-66c4eaa1b0b5');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('c6d3c7a1-06f1-40de-8ad3-814883af2d4b', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('a8bb3598-2bd1-4728-9026-312be039a690', '2026-07-06',
  'cb23d645-0ce3-4173-8f9f-f1133fb88885', null,
  'female',
  array['phone']::public.channel[], false, true,
  false, false, true);
insert into public.assistance_record_private (record_id, procedures) values ('a8bb3598-2bd1-4728-9026-312be039a690', 'Information about the single-parent family certificate.');
insert into public.assistance_record_tags (record_id, tag_id) values ('a8bb3598-2bd1-4728-9026-312be039a690', 'cbf54daf-7c8f-4984-98fe-345caaf17c0b');
insert into public.assistance_record_tags (record_id, tag_id) values ('a8bb3598-2bd1-4728-9026-312be039a690', '1c42c041-07a5-4875-8633-53bf26ddbd5c');
insert into public.assistance_record_referrals (record_id, referral_body_id) values ('a8bb3598-2bd1-4728-9026-312be039a690', 'fc076d3f-0381-4764-bff5-5332f86c6b97');
insert into public.assistance_records (id, occurred_on, member_id, person_name, sex, channels, info_membership,
  info_social_action, info_activities, title_information, title_processing)
values ('34c6818c-ae0f-4712-a525-35355079c67f', '2026-06-10',
  'cb23d645-0ce3-4173-8f9f-f1133fb88885', null,
  'female',
  array['in_person']::public.channel[], false, true,
  true, false, false);
insert into public.assistance_record_private (record_id, procedures) values ('34c6818c-ae0f-4712-a525-35355079c67f', 'Help filling in a housing assistance application.');
insert into public.assistance_record_tags (record_id, tag_id) values ('34c6818c-ae0f-4712-a525-35355079c67f', '4420b045-e331-43bc-921b-b93dd8f39006');
insert into public.assistance_record_tags (record_id, tag_id) values ('34c6818c-ae0f-4712-a525-35355079c67f', 'c74430f8-f07b-4017-96a0-e2d89c6c3783');
set session_replication_role = replica;
do $$
declare
  d integer := current_date - date '2026-11-29';
  i interval := (current_date - date '2026-11-29') * interval '1 day';
begin
  if d = 0 then return; end if;
  update public.contacts set contacted_on = contacted_on + d, responded_on = responded_on + d,
    created_at = created_at + i, updated_at = updated_at + i, gdpr_consent_at = gdpr_consent_at + i;
  update public.members set joined_on = joined_on + d, welcome_email_sent_on = welcome_email_sent_on + d,
    left_on = left_on + d, gdpr_consent_at = gdpr_consent_at + i;
  update public.membership_fees set paid_on = paid_on + d, period_start = period_start + d, period_end = period_end + d;
  update public.member_cards set issued_on = issued_on + d, expires_on = expires_on + d;
  update public.assistance_records set occurred_on = occurred_on + d;
end;
$$;
set session_replication_role = origin;
select public.sync_all_member_fee_statuses();

truncate public.audit_log;

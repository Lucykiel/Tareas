USE plataforma_steam;

INSERT IGNORE INTO estado_videojuego_usuarios
(pk_estado, nombre_estado)
VALUES
(1, 'Cinta Azul'), -- Videojuegos completados al 100%
(2, 'Terminado'), -- Videojuegos completados, historia principal finalizada
(3, 'Pendiente'), -- Juegos que están jugando actualmente
(4, 'Oculto'), -- Juegos ocultos que no desean mostrar
(5, 'No Instalado'), -- Juegos comprados pero que no están descargados en el equipo
(6, 'Wishlist'); -- Juegos en lista de deseos para futuras compras

SELECT * FROM estado_videojuego_usuarios;


INSERT IGNORE INTO usuarios
(pk_usuario, alias, pais)
VALUES
(1, 'Lucykiel', 'Peru'),
(2, 'KiritoSwords', 'España'), -- Perfil: Jugador enfocado en RPGs, acción y títulos exigentes.
(3, 'Alexandro', 'Argentina'), -- Perfil: Amante de la estrategia, simulación y gestión de recursos.
(4, 'VortexApex', 'Australia'), -- Perfil: Muy orientado al multijugador, supervivencia y shooters.
(5, 'EldritchBlade', 'Bélgica'), -- Perfil: Fan de los indies difíciles, juegos de terror, misterio y narrativa oscura.
(6, 'Error404Player', 'Brasil'), -- Perfil: Jugador caótico, adicto a los roguelikes rápidos, juegos minimalistas y de romper récords.
(7, 'NeonPulse', 'Canadá'), -- Perfil: Apasionado por la ciencia ficción, la velocidad, shooters intensos y mundos futuristas.
(8, 'ZenithGamer', 'Chile'), -- Perfil: Fan de los grandes mundos abiertos, clásicos de estrategia y aventuras épicas a largo plazo.
(9, 'MythicRider', 'Corea del Sur'), -- Perfil: Competitivo y disciplinado.
(10, 'Afk_Tacos', 'México'), -- Perfil: Jugador social y relajado.
(11, 'GlitchWave', 'Egipto'), -- Perfil: Amante de los clásicos de culto de Valve, FPS retro y juegos experimentales o de puzles.
(12, 'AlphaPhantom', 'Filipinas'), -- Perfil: Fanático de la saga Monster Hunter, RPGs de acción y títulos con mucha progresión de equipo.
(13, 'RoninGhost', 'Japón'), -- Perfil: Enfocado en la narrativa cinematográfica, acción estilizada y aventuras con gran dirección artística.
(14, 'Procrastinador', 'Kazajistán'), -- Perfil: Hace honor a su nombre.
(15, 'Dystopia_x', 'Noruega'); -- Perfil: Amante de lo postapocalíptico, el terror espacial, la supervivencia extrema y los mundos hostiles.

SELECT * FROM usuarios;


INSERT IGNORE INTO catalogo_steam
(titulo, desarrollador, fecha_lanzamiento, almacenamiento, precio_base)
VALUES
('Elden Ring', 'FromSoftware', '2022-02-25', '60 GB', 59.99),
('Baldur''s Gate 3', 'Larian Studios', '2023-08-03', '150 GB', 59.99),
('Stardew Valley', 'ConcernedApe', '2016-02-26', '500 MB', 13.99),
('Monster Hunter Rise', 'CAPCOM Co., Ltd.', '2022-01-12', '23 GB', 39.99),
('Fallout: New Vegas', 'Obsidian Entertainment', '2010-10-19', '10 GB', 9.99),
('Cyberpunk 2077', 'CD PROJEKT RED', '2020-12-09', '70 GB', 59.99),
('Terraria', 'Re-Logic', '2011-05-16', '500 MB', 9.99),
('Hades', 'Supergiant Games', '2020-09-17', '20 GB', 24.99),
('To the Moon', 'Freebird Games', '2011-11-01', '500 MB', 9.99),
('Grand Theft Auto V', 'Rockstar Games', '2015-04-14', '110 GB', 29.99),
('Portal 2', 'Valve', '2011-04-19', '8 GB', 9.99),
('Left 4 Dead 2', 'Valve', '2009-11-16', '13 GB', 9.99),
('Portal', 'Valve', '2007-10-10', '15 GB', 9.99),
('Dying Light', 'Techland', '2015-01-27', '40 GB', 24.99),
('Vampire Survivors', 'poncle', '2022-10-20', '1 GB', 4.99),
('Half-Life 2', 'Valve', '2004-11-16', '7 GB', 9.99),
('Subnautica', 'Unknown Worlds Entertainment', '2018-01-23', '20 GB', 29.99),
('Crypt of the NecroDancer', 'Brace Yourself Games', '2015-04-23', '3 GB', 14.99),
('The Witcher 3: Wild Hunt', 'CD PROJEKT RED', '2015-05-18', '50 GB', 39.99),
('Slay the Spire', 'MegaCrit', '2019-01-23', '2 GB', 22.99),
('RimWorld', 'Ludeon Studios', '2018-10-17', '1 GB', 31.99),
('Factorio', 'Wube Software', '2020-08-14', '3 GB', 31.99),
('Deep Rock Galactic', 'Ghost Ship Games', '2020-05-13', '3 GB', 29.99),
('Disco Elysium', 'ZA/UM', '2019-10-15', '22 GB', 39.99),
('Celeste', 'Maddy Makes Games', '2018-01-25', '1 GB', 19.99),
('Phasmophobia', 'Kinetic Games', '2020-09-18', '21 GB', 13.99),
('Risk of Rain 2', 'Hopoo Games', '2020-08-11', '4 GB', 24.99),
('The Binding of Isaac: Rebirth', 'Nicalis, Inc.', '2014-11-04', '500 MB', 14.99),
('Cookie Clicker', 'Orteil', '2021-09-01', '200 MB', 4.99),
('Brotato', 'Blobfish', '2022-10-20', '250 MB', 4.99),
('Papers, Please', '3909', '2013-08-08', '100 MB', 9.99),
('Code Vein', 'Bandai Namco Entertainment', '2019-09-26', '35 GB', 59.99),
('Monster Hunter Wilds', 'CAPCOM Co., Ltd.', '2025-02-27', '145 GB', 69.99),
('Hades II', 'Supergiant Games', '2025-09-25', '11 GB', 29.99),
('Monster Hunter World', 'CAPCOM Co., Ltd.', '2018-08-09', '48 GB', 29.99),
('Halo: The Master Chief Collection', 'Xbox Game Studios', '2019-12-03', '300 GB', 39.99),
('Cities: Skylines', 'Colossal Order', '2015-03-10', '4 GB', 29.99),
('Among Us', 'Innersloth', '2018-11-16', '250 MB', 4.99),
('Garry''s Mod', 'Facepunch Studios', '2006-11-29', '5 GB', 9.99),
('God of War', 'Jetpack Interactive', '2022-01-14', '70 GB', 49.99),
('Red Dead Redemption 2', 'Rockstar Games', '2019-12-05', '150 GB', 59.99),
('Dead Cells', 'Motion Twin', '2018-08-07', '2 GB', 24.99),
('Project Zomboid', 'The Indie Stone', '2013-11-08', '5 GB', 19.99),
('The Forest', 'Endnight Games', '2018-04-30', '5 GB', 19.99),
('Satisfactory', 'Coffee Stain Studios', '2024-09-10', '15 GB', 39.99),
('Don''t Starve Together', 'Klei Entertainment', '2016-04-21', '3 GB', 14.99),
('A Way Out', 'Hazelight Studios', '2018-03-23', '25 GB', 29.99),
('Barotrauma', 'FakeFish', '2023-03-13', '1 GB', 29.99),
('Ori and the Blind Forest', 'Moon Studios', '2015-03-11', '8 GB', 19.99),
('BattleBit Remastered', 'SgtOkiDoki', '2023-06-15', '2 GB', 14.99),
('Slime Rancher', 'Monomi Park', '2017-08-01', '1 GB', 19.99),
('Schedule I', 'Greenhouse Games', '2023-05-12', '4 GB', 12.99),
('Super Meat Boy', 'Team Meat', '2010-11-30', '300 MB', 14.99),
('Amnesia: The Dark Descent', 'Frictional Games', '2010-09-08', '3 GB', 19.99),
('Hollow Knight', 'Team Cherry', '2017-02-24', '9 GB', 14.99),
('GRIS', 'Nomada Studio', '2018-12-13', '4 GB', 16.99),
('Stellaris', 'Paradox Development Studio', '2016-05-09', '10 GB', 39.99),
('Cities: Skylines II', 'Colossal Order', '2023-10-24', '60 GB', 49.99),
('Mount & Blade II: Bannerlord', 'TaleWorlds Entertainment', '2022-10-25', '60 GB', 49.99),
('Outer Wilds', 'Mobius Digital', '2020-06-18', '8 GB', 22.99),
('Metro Exodus', '4A Games', '2019-02-15', '59 GB', 39.99),
('BioShock Infinite', 'Irrational Games', '2013-03-26', '30 GB', 29.99),
('Cuphead', 'Studio MDHR', '2017-09-29', '4 GB', 19.99),
('Dark Souls III', 'FromSoftware', '2016-04-12', '25 GB', 39.99),
('Bloons TD 6', 'Ninja Kiwi', '2018-12-18', '2 GB', 13.99),
('Mirror''s Edge', 'DICE', '2009-01-13', '8 GB', 9.99),
('Age of Empires II: Definitive Edition', 'Forgotten Empires', '2019-11-14', '30 GB', 19.99),
('KINGDOM HEARTS -HD 1.5+2.5 ReMIX-', 'Square Enix', '2024-06-13', '60 GB', 39.99),
('Just Cause 3', 'Avalanche Studios', '2015-12-01', '54 GB', 19.99),
('Nine Sols', 'Red Candle Games', '2024-05-29', '20 GB', 29.99),
('Detroit: Become Human', 'Quantic Dream', '2020-06-18', '55 GB', 39.99),
('Grand Theft Auto IV', 'Rockstar Games', '2008-12-02', '22 GB', 19.99),
('Left 4 Dead', 'Valve', '2008-11-17', '7 GB', 9.99),
('Spore', 'Maxis', '2008-12-19', '6 GB', 19.99),
('Titan Quest', 'Iron Lore Entertainment', '2006-06-26', '5 GB', 19.99),
('Balatro', 'LocalThunk', '2024-02-20', '150 MB', 14.99),
('Mafia: Definitive Edition', 'Hangar 13', '2020-09-25', '50 GB', 39.99),
('Borderlands 2', 'Gearbox Software', '2012-09-18', '13 GB', 19.99),
('XCOM 2', 'Firaxis Games', '2016-02-05', '45 GB', 49.99),
('Cities in Motion', 'Colossal Order', '2011-02-22', '2 GB', 19.99),
('Euro Truck Simulator 2', 'SCS Software', '2012-10-19', '25 GB', 19.99),
('Outlast', 'Red Barrels', '2013-09-04', '30 GB', 19.99),
('The Stanley Parable', 'Cavedog / Galactic Cafe', '2013-10-17', '3 GB', 14.99),
('Hotline Miami', 'Dennaton Games', '2012-10-23', '500 MB', 9.99),
('Doom', 'id Software', '2016-05-13', '55 GB', 19.99),
('Battlefield 1', 'DICE', '2016-10-21', '50 GB', 39.99),
('Tails of Iron', 'Odd Bug Studio', '2021-09-17', '2 GB', 24.99),
('Tails of Iron 2: Whiskers of Winter', 'Odd Bug Studio', '2025-01-28', '6 GB', 24.99),
('Dead Space', 'Visceral Games', '2008-10-20', '10 GB', 19.99),
('Subnautica: Below Zero', 'Unknown Worlds Entertainment', '2021-05-14', '15 GB', 29.99),
('Plants vs. Zombies: Game of the Year', 'PopCap Games, Inc.', '2009-05-05', '650 MB', 4.99),
('Risk of Rain Returns', 'Hopoo Games', '2023-11-08', '500 MB', 14.99),
('Grim Dawn', 'Crate Entertainment', '2016-02-25', '5 GB', 24.99),
('Cat Quest', 'The Gentlebros', '2017-08-08', '1 GB', 12.99),
('Cat Quest II', 'The Gentlebros', '2019-09-24', '2 GB', 14.99),
('Cat Quest III', 'The Gentlebros', '2024-08-08', '1 GB', 19.99),
('Age of Mythology: Retold', 'World Edge', '2024-09-04', '25 GB', 49.99),
('The Binding of Isaac', 'Edmund McMillen', '2011-09-28', '50 MB', 4.99),
('Chained Together', 'Anegar Games', '2024-06-19', '6 GB', 4.99),
('Kingdom Two Crowns', 'Raw Fury', '2018-12-11', '1 GB', 19.99);

SELECT * FROM catalogo_steam;


INSERT IGNORE INTO promociones
(fk_videojuego, porcentaje_descuento)
VALUES
(1, 20),
(2, 50),
(3, 75),
(4, 30),
(5, 60),
(6, 40),
(7, 80),
(8, 25),
(9, 50),
(10, 35),
(11, 75), -- Portal 2 (Clásico de Valve, descuento alto)
(12, 80), -- Left 4 Dead 2 (Clásico multijugador muy rebajado)
(13, 80), -- Portal (Clásico de puzles)
(14, 60), -- Dying Light (Juego de acción/supervivencia de precio medio)
(15, 25), -- Vampire Survivors (Juego indie muy económico, menor porcentaje)
(16, 80), -- Half-Life 2 (Clásico histórico)
(17, 50), -- Subnautica (Aventura de supervivencia)
(18, 75), -- Crypt of the NecroDancer (Indie clásico con buena rebaja)
(19, 70), -- The Witcher 3: Wild Hunt (RPG grande que suele tener excelentes ofertas)
(20, 50), -- Slay the Spire (Roguelike de cartas muy popular)
(21, 20),
(22, 0),
(23, 65),
(24, 75),
(25, 75),
(26, 25),
(27, 50),
(28, 50),
(29, 60),
(30, 30),
(31, 50),
(32, 60),
(33, 0),
(34, 15),
(35, 67),
(36, 60),
(37, 75),
(38, 50),
(39, 75),
(40, 40),
(41, 67),
(42, 50),
(43, 33),
(44, 75),
(45, 20),
(46, 75),
(47, 70),
(48, 50),
(49, 75),
(50, 30),
(51, 60),
(52, 25),
(53, 75),
(54, 80),
(55, 60),
(56, 75),
(57, 50),
(58, 60),
(59, 35),
(60, 50),
(61, 60),
(62, 75),
(63, 50),
(64, 50),
(65, 50),
(66, 75),
(67, 50),
(68, 35),
(69, 75),
(70, 20),
(71, 60),
(72, 75),
(73, 80),
(74, 75),
(75, 60),
(76, 10),
(77, 75),
(78, 75),
(79, 60),
(80, 50),
(81, 50),
(82, 25),
(83, 60),
(84, 75),
(85, 50),
(86, 60),
(87, 75),
(88, 40),
(89, 50),
(90, 75),
(91, 60),
(92, 30),
(93, 50),
(94, 75),
(95, 20),
(96, 60),
(97, 50),
(98, 75),
(99, 40),
(100, 50);

SELECT * FROM promociones;


INSERT IGNORE INTO logros
(fk_videojuego, nombre_logro, descripción, rareza_global)
VALUES
(1, 'Margit, el Aojo Cruel', 'Derrotaste a Margit, el Aojo Cruel.', 71.0),
(1, 'Portafragmentos Godric', 'Derrotaste al portafragmentos Godric.', 65.1),
(2, 'Fuga de Averno', 'Toma el control del nautiloide y escapa de los Infiernos.', 89.0),
(2, 'Juego de rol', 'Completa diez objetivos de trasfondo en una sola partida: eres uno con tu personaje.', 56.9),
(3, 'Multimillonario', 'Consigue un patrimonio neto de 10.000.000 de granos.', 8.9),
(3, 'Maestro de la granja', 'Completa todos los lotes del Centro Cívico.', 15.3),
(4, 'Trofeo heroico', 'La enseña de un gran héroe que ha conseguido un gran número de recompensas', 0.7),
(4, 'Escudo de corona de oro', 'Se concede por registrar casi todos los monstruos dignos de la corona de oro', 1.0),
(5, 'Solo para profesionales', 'Has completado tres desafíos de tres estrellas cualquiera del Gun Runners'' Arsenal (GRA).', 1.9),
(5, 'Superviviente del desierto', 'Has curado 10.000 puntos de daño con comida.', 3.4),
(6, 'El camino a la gloria', 'Completa todas las misiones secundarias de la trama principal de los PNJ de apoyo.', 12.4),
(6, 'Te lo tengo guardado', 'Consigue todos los vehículos que se pueden comprar.', 5.8),
(7, '¡Timber!', 'Derrota al Ojo de Cthulhu por primera vez.', 65.2),
(7, 'Mejor imposible', 'Consigue el equipamiento definitivo de armadura y herramientas.', 4.1),
(8, 'Amigos para siempre', 'Consigue el nivel máximo de todos los recuerdos estándar.', 5.9),
(8, 'Colección completa', 'Consigue todos los compañeros ctónicos.', 6.7),
(9, 'Wish Granted', 'Envía a Johnny a la luna.', 61.8),
(10, 'Cerebros', 'GTA Online: completa los 3 desafíos Cerebro delictivo de Golpe del Juicio Final.', 1.3),
(10, 'Elitista', 'GTA Online: completa los 3 desafíos de élite de Golpe del Juicio Final.', 1.3),
(11, 'Sigo vivo', 'Completa el circuito 4 sin que muráis ni tú ni tu compañero de equipo.', 2.4),
(11, 'Concurso de talentos', 'No pierdas ningún cubo en la cámara 6 del circuito cooperativo de geles de movilidad.', 2.7),
(12, 'AÚN QUEDA ALGO QUE DEMOSTRAR', 'Sobrevive a todas las campañas en Experto.', 1.7),
(12, 'EL AUTÉNTICO REY', 'Sobrevive a todas las campañas en modo Realismo en dificultad Experto.', 1.3),
(13, 'Ciencia básica', 'Consigue medallas de bronce en todos los desafíos de Portal.', 2.6),
(13, 'Ciencia pura', 'Consigue medallas de oro en todos los desafíos de Portal.', 1.3),
(14, 'El niño que lloró: ¡Lobos!', 'Completa todas las misiones de cuarentena.', 2.1),
(14, 'Todo por escrito', 'Encuentra todos los coleccionables de texto.', 1.5),
(15, 'Un secreto revelado', 'Abre todos los ataúdes.', 3.2),
(15, 'Maestro de la baraja', 'Desbloquea todos los Arcanos.', 2.4),
(16, 'Pequeño hombre espacial', 'Envía al gnomo de jardín al espacio.', 4.5),
(16, 'Barrio de los estibadores', 'Atraviesa la playa en Sandtraps sin tocar la arena.', 3.1),
(17, 'Deja solo huellas', 'Construye una cápsula temporal y despliégala.', 14.5),
(17, 'Vete entre las estrellas', 'Lanza el cohete Neptuno.', 14.1),
(18, 'Impossible, Right?', 'Completa All Zones Mode con Coda.', 0.04),
(18, 'Lowest of the Low', 'Completa All Characters Mode en modo Low% (sin recoger objetos ni usar santuarios).', 0.01),
(19, 'Maestro tirador', 'Mata a 50 oponentes humanoides y no humanos disparándoles en la cabeza con una ballesta.', 2.8),
(19, 'Camino de la Senda', 'Completa el juego en el nivel de dificultad La marcha de la muerte.', 2.7),
(20, '¿Quién necesita reliquias?', 'Gana una partida con una sola reliquia.', 2.1),
(20, 'Ascendencia', 'Supera el nivel de Ascensión 20.', 1.9),
(21, 'Archonexus', 'Vende tu colonia tres veces y alcanza el núcleo del Archonexus.', 1.6),
(21, 'Anomalía controlada', 'Atrae y derrota al núcleo del vacío monolítico.', 0.8),
(22, 'No hay tiempo para charlas', 'Termina el juego en menos de 8 horas.', 1.4),
(22, 'Suministro masivo 3', 'Produce 20 millones de circuitos electrónicos.', 1.1),
(23, 'Si te quedas en el infierno...', 'Completa una Inmersión Profunda de Élite.', 3.2),
(23, 'Empleado del mes', 'Alcanza el ascenso legendario con los cuatro enanos.', 0.8),
(24, 'El poli más trágico', 'Consigue que Kim te odie de verdad.', 1.6),
(24, 'El tipo del archivo', 'Completa el juego en modo Hardcore.', 1.1),
(25, 'Adiós', 'Completa el Capítulo 9.', 6.2),
(25, '¡Guau!', 'Consigue la fresa lunar.', 3.8),
(26, 'Apocalipsis dorado', 'Completa el desafío de Apocalipsis en dificultad máxima en Sunny Meadows.', 0.7),
(26, 'Investigador de élite', 'Alcanza el prestigio III.', 0.6),
(27, 'Maestro de la Eclipse', 'Completa el modo Eclipse 8 con cualquier superviviente.', 1.5),
(27, 'Maestría: Mercenario', 'Vence el juego o oblitera en dificultad Monzón como Mercenario.', 1.2),
(28, 'The Real Platinum God', 'Desbloquea todos los objetos y finales del juego base.', 2.3),
(28, 'Dead God', 'Desbloquea todos los logros, objetos y secretos de todas las expansiones.', 1.8),
(29, 'Endless cycle', 'Asciende 1000 veces.', 0.6),
(29, 'Seven horseshoes', 'Haz clic en 27 777 galletas doradas.', 0.4),
(30, 'Peligro 5', 'Gana una partida en dificultad Peligro 5.', 14.8),
(30, 'Rey', 'Gana una partida con el personaje Rey en Peligro 5.', 6.1),
(31, 'Gloria a Arstotzka', 'Completa el juego obteniendo el final 20.', 5.4),
(31, 'Demasiado honesto', 'Entrega al agente de la EZIC los documentos de las dos entregas.', 3.2),
(32, 'Reputación exaltada', 'Aumenta tu reputación de compañero al rango 30.', 2.9),
(32, 'Determinación del sucesor', 'Mira todos los finales.', 2.4),
(33, 'Maestro de coronas miniaturas', 'Obtén una corona miniatura para muchos monstruos grandes.', 1.4),
(33, 'Maestro de coronas gigantes', 'Obtén una corona de oro gigante para muchos monstruos grandes.', 1.3),
(34, 'Campeón de la Noche', 'Supera las pruebas más difíciles de la Noche.', 1.8),
(34, 'Hijo de la Luna', 'Desbloquea todos los aspectos de armas y mejoras ocultas.', 1.2),
(35, 'Maestro de coronas miniaturas', 'Obtén una corona miniatura para casi todos los monstruos del rango maestro.', 0.8),
(35, 'Maestro de coronas gigantes', 'Obtén una corona gigante para casi todos los monstruos del rango maestro.', 0.7),
(36, 'Monopolio', 'Completa Halo 2 en Legendario en menos de 3 horas.', 0.5),
(36, 'Maestro de LASO', 'Completa todas las listas de juego LASO de Halo: CE, Halo 2, Halo 3 y Halo 4.', 0.2),
(37, '1001 noches', 'Experimenta 1001 noches en el juego.', 0.7),
(37, '¿Qué es eso de ahí?', 'Experimenta todos los desastres naturales.', 0.4),
(38, 'ASTRONAUTA', 'Completa 500 tareas en total.', 2.1),
(38, 'AZOTE', 'Consigue 150 asesinatos en total.', 1.8),
(39, 'Súper estrella', 'Juega durante 1 año en tiempo real.', 0.3),
(39, 'Yes, I am the real Garry!', 'Juega en el mismo servidor que Garry Newman.', 0.2),
(40, 'Padre e hijo', 'Obtén todos los demás trofeos.', 11.4),
(40, 'Juicio de los caídos', 'Derrota a las nueve valquirias.', 13.8),
(41, 'Zoólogo', 'Estudia a todos los animales de todos los estados en el modo Historia.', 1.3),
(41, 'A flor de piel', 'Despelleja a todas las especies de animales en el modo Historia.', 1.1),
(42, 'Inquebrantable', 'Termina el juego con el 5.º nivel de boss cell activo.', 2.1),
(42, 'El fin', 'Derrota al jefe definitivo del juego.', 1.6),
(43, '¡En tus marcas, listos, ya!', 'Encuentra un coche con las llaves puestas, gasolina y buen estado al primer intento.', 2.5),
(43, 'Superviviente de invierno', 'Sobrevive durante 1 año.', 1.8),
(44, 'Superviviente', 'Sobrevive 100 días.', 3.4),
(44, 'Se acabó el mal camino', 'Completa el juego encontrando a Timmy.', 5.2),
(45, '¡Adelante, pionero!', 'Completa la Fase 4 del Ascensor Orbital.', 12.5),
(45, 'El dilema del prisionero', 'Envía un total de 1.000.000 de unidades de cada recurso principal.', 1.1),
(46, 'Rey del castillo', 'Derrota al Rey de los Cáridos (Klaus).', 3.8),
(46, 'Señor de las sombras', 'Derrota a la Tejedora de Sombras.', 2.1),
(47, 'Inseparables', 'Termina el juego juntos.', 43.5),
(47, 'Toma y daca', 'Gana el minijuego de lanzar herraduras.', 22.4),
(48, 'Marinero de agua dulce', 'Completa una campaña en dificultad normal o superior.', 4.2),
(48, 'Abisal', 'Alcanza la profundidad máxima en el Abismo.', 2.8),
(49, 'Inmortal', 'Termina el juego sin morir.', 0.6),
(49, 'Imparable', 'Termina el juego en modo Difícil.', 1.9),
(50, 'Veterano de guerra', 'Alcanza el rango 200.', 1.4),
(50, 'Maestro médico', 'Cura 100.000 puntos de daño a tus aliados.', 2.2),
(51, '¡A por todas!', 'Completa la Aventura de Slime Rancher.', 28.1),
(51, '5 Días de 7 de la Mañana', 'Consigue un total de 50.000 nuevosises en el Modo Aventura.', 3.2),
(52, 'Magnate del imperio', 'Alcanza un patrimonio neto total de 10.000.000 $.', 1.4),
(52, 'El rey del cartel', 'Desbloquea todas las regiones y proveedores del mapa.', 3.2),
(53, 'Impossible Boy', 'Completa Cotton Alley Dark World sin morir.', 0.2),
(53, 'Demon Boy', 'Completa Hell Dark World sin morir.', 0.4),
(54, 'Masoquista', 'Completa el juego en el modo Difícil.', 1.2),
(54, 'Maestro de los archivos', 'Recoge todas las notas del juego.', 2.8),
(55, 'Abraza el Vacío', 'Asciende al Panteón de Hallownest y ocupa tu lugar en la cima.', 4.4),
(55, 'Alma de acero', 'Completa el juego en modo Alma de acero.', 4.2),
(56, 'Infancia', 'Recuerda el pasado.', 15.6),
(56, 'Anguila', 'Evita que te muerda la anguila.', 18.2),
(57, 'Qué fue será', 'Cierra el bucle o no lo hagas.', 1.9),
(57, 'Galatron', 'Consigue el Galatron.', 0.4),
(58, 'Cuatro estaciones', 'Experimenta las cuatro estaciones del año en una misma ciudad.', 12.1),
(58, 'Un poco de todo', 'Desbloquea todos los edificios emblemáticos.', 2.3),
(59, 'Emperador', 'Conquista todo Calradia.', 0.8),
(59, 'Destructor de corazones', 'Ejecuta a 100 señores.', 1.1),
(60, 'Aterrizaje brusco', 'Aterriza en la Estación Solar de forma manual.', 4.6),
(60, 'Principiante con suerte', 'Completa el juego en el primer bucle.', 2.1),
(61, 'Modo Ranger', 'Completa el juego en dificultad Ranger Difícil.', 2.6),
(61, 'Voluntad de hierro', 'Completa el juego en modo Voluntad de hierro.', 0.9),
(62, 'Búsqueda del tesoro', 'Completa el juego en modo 1999 sin comprar nada en una máquina Dollar Bill.', 2.8),
(62, 'Ciudadano azul', 'Completa todos los desafíos de cinta azul en Enfrentamiento en las nubes.', 0.8),
(63, 'Alma de tinta', 'Derrota a todos los jefes en modo Experto.', 4.6),
(63, 'Pacifista', 'Completa todos los niveles de correr y disparar sin matar a ningún enemigo.', 3.8),
(64, 'Maestro de los anillos', 'Consigue todos los anillos.', 4.8),
(64, 'El alma oscura', 'Consigue todos los logros.', 4.4),
(65, 'Sapper', 'Explota 5.000.000 de bloons fortificados.', 0.7),
(65, 'Un año entero', 'Abre el cofre diario 365 veces.', 0.5),
(66, '¡Aún más extremo!', 'Consigue una puntuación de contrarreloj de 90 estrellas.', 0.6),
(66, 'Superestrella', 'Consigue una puntuación de contrarreloj de 50 estrellas.', 1.4),
(67, 'Maestro de Roma', 'Gana una partida con cada civilización.', 1.3),
(67, 'Hijo de la guerra', 'Completa todas las campañas del juego base en dificultad Difícil.', 0.9),
(68, 'Maestro de la Guía de Informes', 'Completa todos los Diarios de Pepito Grillo en todos los juegos de la colección.', 1.1),
(68, 'Campeón del Coliseo', 'Completa todos los torneos del Coliseo del Olimpo en dificultad Experto.', 2.4),
(69, 'Ganador de ganadores', 'Consigue 5 engranajes en todos los desafíos.', 1.7),
(69, 'Rey de Medici', 'Alcanza el 100 % de compleción.', 1.9),
(70, 'El camino del Tao', 'Derrota al jefe final verdadero en modo Estándar.', 8.4),
(70, 'Coleccionista definitivo', 'Consigue todos los objetos y mejoras del juego.', 6.2),
(71, 'Ratón de biblioteca', 'Encuentra todas las revistas del juego.', 4.9),
(71, 'Volveré', 'Haz que Connor muera y regrese en cada oportunidad antes de llegar a Jericho.', 4.1),
(72, '¡Busca a Carballo!', 'Desbloquea la isla de Alderney.', 26.5),
(72, 'Quiero a este equipo', 'Desbloquea la habilidad especial de apoyo de todos los amigos supervivientes.', 1.9),
(73, 'Un par de Ases', 'Sobrevive a cualquier campaña en dificultad Experto.', 4.2),
(73, 'Contra la pared', 'Sobrevive a una campaña entera en Experto con el realismo activado.', 2.1),
(74, 'Arquitecto espacial', 'Crea 50 edificios en el modo Planeta.', 3.1),
(74, 'Señor del universo', 'Completa el juego en dificultad Difícil.', 1.8),
(75, 'Legendario', 'Completa el juego en dificultad Legendaria.', 3.4),
(75, 'Cazador de reliquias', 'Completa una reliquia o amuleto legendario.', 2.2),
(76, 'Completionist++', 'Gana una partida en Pozo Dorado con cada comodín.', 0.2),
(76, 'Rey de los números', 'Consigue 1.000.000.000 de fichas en una sola mano.', 1.4),
(77, 'El arte del carcelero', 'Completa la historia principal en dificultad Clásica.', 4.1),
(77, 'Prohibido estacionar', 'Encuentra todas las revistas de postales ocultas.', 2.8),
(78, 'Challenger Accepted', 'Completa el nivel 1 de todos los desafíos no específicos de un personaje con un solo personaje.', 1.5),
(78, '¡Hasta nunca, Terramorphous!', 'Derrota a Terramorphous el Invencible.', 3.2),
(79, 'Campaña mortal', 'Completa el juego en dificultad Imposible.', 0.9),
(79, 'Valhalla', 'Pierde a un soldado veterano con el rango más alto en dificultad Imposible.', 1.3),
(80, 'Hombre de negocios', 'Consigue un valor de empresa de 10.000.000 $ en el modo Sandbox.', 1.2),
(80, 'Puntualidad británica', 'Consigue que el 95% de los pasajeros estén satisfechos en una ciudad grande.', 2.1),
(81, 'Grand Seigneur', 'Consigue un beneficio de al menos 400.000 € y realiza una entrega en menos de 3 horas de juego.', 3.5),
(81, 'Adepto al peligro', 'Completa una entrega de carga pesada con éxito y sin sufrir ningún daño.', 2.4),
(82, 'Lunático', 'Termina el juego en modo Insano (sin puntos de control y muerte instantánea).', 1.8),
(82, 'Bronceado', 'Termina el juego.', 14.5),
(83, '¡Fuera de aquí!', 'Intenta salir por la ventana tantas veces como sea necesario.', 2.4),
(83, 'Dedicación', 'Juega a The Stanley Parable durante un martes entero, de 12:00 a. m. a 12:00 p. m.', 1.1),
(84, 'El fin de la línea', 'Consigue todas las letras de rompecabezas y desbloquea el verdadero final.', 3.2),
(84, 'A por el A+', 'Consigue una clasificación A+ en todos los capítulos.', 2.1),
(85, '¡A por todas!', 'Completa todas las misiones secundarias y desafíos de campaña en Ultra-Pesadilla.', 0.9),
(85, 'Maestro de la UAC', 'Consigue todas las colecciones clásicas de mapas.', 2.5),
(86, 'El mundo es tuyo', 'Completa todas las historias de guerra en dificultad Difícil.', 3.1),
(86, 'Los archivos de la contienda', 'Encuentra todos los manuales de campo en la campaña.', 2.4),
(87, 'Rana estofada', 'Derrota al general Greenbeard en dificultad Sangrienta.', 2.3),
(87, 'Rey de los roedores', 'Completa el juego en dificultad Sangrienta.', 1.5),
(88, 'Venganza gélida', 'Derrota al jefe final en la máxima dificultad.', 1.8),
(88, 'Cazador de bestias ápice', 'Derrota a todas las bestias legendarias de las tierras heladas.', 2.2),
(89, 'Imposible', 'Completa el juego en dificultad Imposible.', 2.7),
(89, 'Tercera ley de Newton', 'Mata a 30 enemigos usando el módulo Kinesis.', 6.4),
(90, 'Pionero persistente', 'Construye cada uno de los hábitats y vehículos principales.', 8.1),
(90, 'Arquitecto congelado', 'Completa la historia principal de Al-An.', 11.2),
(91, 'Inmortal', 'Supera 40 banderas seguidas en el Superviviente Infinito.', 1.4),
(91, 'Conocedor de guisantes', 'Completa todos los minijuegos y rompecabezas.', 6.8),
(92, 'Monzón', 'Vence el juego en dificultad Monzón.', 2.1),
(92, 'Juicio', 'Completa todas las pruebas de Providencia.', 1.4),
(93, '¡Inmortal!', 'Derrota al jefe final en dificultad Definitiva en modo Incondicional.', 0.8),
(93, 'Destructor de dioses', 'Derrota a Callagadra en dificultad Definitiva.', 0.9),
(94, 'Miau-nifico', 'Completa las 99 mazmorras y cuevas.', 12.4),
(94, 'Gato de desafío', 'Completa el juego con al menos 3 modificadores de dificultad activos.', 3.8),
(95, 'Rey de los gatos y perros', 'Completa todas las misiones secundarias y mazmorras.', 14.2),
(95, 'Nivel 99', 'Alcanza el nivel 99.', 11.5),
(96, 'Señor de los mares', 'Derrota a todos los jefes opcionales y limpia todas las guaridas piratas.', 15.1),
(96, 'Gato legendario', 'Consigue todas las armas, hechizos y armaduras del juego.', 13.8),
(97, 'Titán', 'Completa la campaña La caída del Tridente en dificultad Titán.', 2.4),
(97, 'Panteón completo', 'Gana una partida con cada dios mayor.', 3.1),
(98, 'Platinum God', 'Desbloquea todos los objetos y secretos del juego original.', 1.9),
(98, 'Eternal God', 'Completa la expansión Eternal Edition al 100%.', 1.1),
(99, 'Maestro de las cadenas', 'Alcanza la cima en modo Lava.', 2.8),
(99, 'Ala libre', 'Alcanza la cima sin usar las alas en dificultad Normal o superior.', 4.5),
(100, 'Reino eterno', 'Destruye todos los portales de las cinco islas en un solo reinado.', 2.1),
(100, 'Coronado de gloria', 'Completa una campaña en dificultad Maldita.', 1.2);

SELECT * FROM logros;


INSERT IGNORE INTO catalogo_usuarios
(fk_usuario, fk_videojuego, fk_estado)
VALUES
(1, 4, 1),
(1, 5, 3),
(1, 12, 2),
(1, 14, 5),
(1, 15, 1),
(1, 18, 4),
(1, 29, 3),
(1, 32, 1),
(1, 36, 2),
(1, 55, 3),
(1, 70, 1),
(1, 76, 4),
(1, 82, 5),
(1, 87, 1),
(1, 95, 3),
(2, 1, 1),
(2, 6, 2),
(2, 8, 2),
(2, 19, 3),
(2, 24, 5),
(2, 33, 6),
(2, 34, 6),
(2, 40, 2),
(2, 42, 3),
(2, 55, 1),
(2, 61, 5),
(2, 64, 2),
(2, 68, 3),
(2, 70, 6),
(2, 85, 4),
(3, 3, 1),
(3, 11, 2),
(3, 13, 2),
(3, 21, 1),
(3, 22, 3),
(3, 31, 2),
(3, 37, 5),
(3, 45, 3),
(3, 57, 3),
(3, 58, 6),
(3, 59, 5),
(3, 67, 1),
(3, 79, 3),
(3, 81, 5),
(3, 97, 6),
(4, 10, 2),
(4, 12, 5),
(4, 17, 2),
(4, 23, 1),
(4, 26, 3),
(4, 27, 1),
(4, 38, 4),
(4, 39, 4),
(4, 41, 6),
(4, 43, 3),
(4, 44, 5),
(4, 46, 5),
(4, 48, 6),
(4, 50, 3),
(4, 99, 1),
(5, 2, 2),   -- Baldur's Gate 3 (Terminado)
(5, 18, 3),  -- Crypt of the NecroDancer (Pendiente)
(5, 25, 1),  -- Celeste (Cinta Azul)
(5, 53, 5),  -- Amnesia: The Dark Descent (No Instalado)
(5, 55, 2),  -- Hollow Knight (Terminado)
(5, 56, 3),  -- GRIS (Pendiente)
(5, 60, 6),  -- Outer Wilds (Wishlist)
(5, 71, 1),  -- Detroit: Become Human (Cinta Azul)
(5, 77, 6),  -- The Stanley Parable (Wishlist)
(5, 78, 4),  -- Hotline Miami (Oculto)
(5, 82, 3),  -- Outlast (Pendiente)
(5, 90, 5),  -- Risk of Rain Returns (No Instalado)
(5, 91, 1),  -- Grim Dawn (Cinta Azul)
(5, 96, 6),  -- The Binding of Isaac (Wishlist)
(5, 100, 2), -- Kingdom Two Crowns (Terminado)
(6, 7, 2),   -- Terraria (Terminado)
(6, 14, 3),  -- Dying Light (Pendiente)
(6, 15, 1),  -- Vampire Survivors (Cinta Azul)
(6, 20, 2),  -- Slay the Spire (Terminado)
(6, 28, 1),  -- The Binding of Isaac: Rebirth (Cinta Azul)
(6, 29, 3),  -- Cookie Clicker (Pendiente)
(6, 30, 1),  -- Brotato (Cinta Azul)
(6, 42, 2),  -- Dead Cells (Terminado)
(6, 65, 3),  -- Bloons TD 6 (Pendiente)
(6, 75, 6),  -- Balatro (Wishlist)
(6, 88, 5),  -- Subnautica: Below Zero (No Instalado)
(6, 89, 4),  -- Plants vs. Zombies: Game of the Year (Oculto)
(6, 92, 5),  -- Cat Quest (No Instalado)
(6, 93, 6),  -- Cat Quest II (Wishlist)
(6, 94, 6),  -- Cat Quest III (Wishlist)
(7, 6, 1),   -- Cyberpunk 2077 (Cinta Azul)
(7, 16, 2),  -- Half-Life 2 (Terminado)
(7, 32, 3),  -- Code Vein (Pendiente)
(7, 36, 1),  -- Halo: The Master Chief Collection (Cinta Azul)
(7, 49, 2),  -- Ori and the Blind Forest (Terminado)
(7, 62, 5),  -- BioShock Infinite (No Instalado)
(7, 63, 3),  -- Cuphead (Pendiente)
(7, 66, 4),  -- Mirror's Edge (Oculto)
(7, 69, 5),  -- Just Cause 3 (No Instalado)
(7, 83, 2),  -- Doom (Terminado)
(7, 84, 3),  -- Battlefield 1 (Pendiente)
(7, 86, 6),  -- Dead Space (Wishlist)
(7, 98, 6),  -- Chained Together (Wishlist)
(7, 12, 5),  -- Left 4 Dead 2 (No Instalado)
(7, 50, 6),  -- BattleBit Remastered (Wishlist)
(8, 4, 1),   -- Monster Hunter Rise (Cinta Azul)
(8, 5, 2),   -- Fallout: New Vegas (Terminado)
(8, 9, 3),   -- To the Moon (Pendiente)
(8, 19, 1),  -- The Witcher 3: Wild Hunt (Cinta Azul)
(8, 35, 2),  -- Monster Hunter World (Terminado)
(8, 41, 3),  -- Red Dead Redemption 2 (Pendiente)
(8, 47, 5),  -- A Way Out (No Instalado)
(8, 51, 6),  -- Slime Rancher (Wishlist)
(8, 52, 4),  -- Schedule I (Oculto)
(8, 54, 3),  -- Super Meat Boy (Pendiente)
(8, 57, 5),  -- Stellaris (No Instalado)
(8, 59, 6),  -- Mount & Blade II: Bannerlord (Wishlist)
(8, 73, 2),  -- Left 4 Dead (Terminado)
(8, 74, 5),  -- Spore (No Instalado)
(8, 80, 6),  -- Cities in Motion (Wishlist)
(9, 1, 2),   -- Elden Ring (Terminado)
(9, 8, 1),   -- Hades (Cinta Azul)
(9, 20, 1),  -- Slay the Spire (Cinta Azul)
(9, 25, 2),  -- Celeste (Terminado)
(9, 34, 6),  -- Hades II (Wishlist)
(9, 42, 3),  -- Dead Cells (Pendiente)
(9, 53, 2),  -- Super Meat Boy (Terminado)
(9, 63, 1),  -- Cuphead (Cinta Azul)
(9, 64, 2),  -- Dark Souls III (Terminado)
(9, 67, 3),  -- Age of Empires II: Definitive Edition (Pendiente)
(9, 70, 3),  -- Nine Sols (Pendiente)
(9, 76, 6),  -- Balatro (Wishlist)
(9, 84, 5),  -- Hotline Miami (No Instalado)
(9, 87, 3),  -- Tails of Iron (Pendiente)
(9, 97, 6),  -- Age of Mythology: Retold (Wishlist)
(10, 3, 1),  -- Stardew Valley (Cinta Azul)
(10, 10, 2), -- Grand Theft Auto V (Terminado)
(10, 12, 1), -- Left 4 Dead 2 (Cinta Azul)
(10, 23, 3), -- Deep Rock Galactic (Pendiente)
(10, 26, 2), -- Phasmophobia (Terminado)
(10, 38, 1), -- Among Us (Cinta Azul)
(10, 39, 5), -- Garry's Mod (No Instalado)
(10, 44, 3), -- The Forest (Pendiente)
(10, 46, 5), -- Don't Starve Together (No Instalado)
(10, 47, 2), -- A Way Out (Terminado)
(10, 51, 3), -- Slime Rancher (Pendiente)
(10, 52, 6), -- Schedule I (Wishlist)
(10, 65, 5), -- Bloons TD 6 (No Instalado)
(10, 74, 4), -- Spore (Oculto)
(10, 99, 6), -- Chained Together (Wishlist)
(11, 5, 3),  -- Fallout: New Vegas (Pendiente)
(11, 11, 1), -- Portal 2 (Cinta Azul)
(11, 13, 2), -- Portal (Terminado)
(11, 16, 1), -- Half-Life 2 (Cinta Azul)
(11, 31, 2), -- Papers, Please (Terminado)
(11, 48, 6), -- Barotrauma (Wishlist)
(11, 60, 2), -- Outer Wilds (Terminado)
(11, 62, 3), -- BioShock Infinite (Pendiente)
(11, 66, 5), -- Mirror's Edge (No Instalado)
(11, 72, 5), -- Grand Theft Auto IV (No Instalado)
(11, 73, 4), -- Left 4 Dead (Oculto)
(11, 78, 3), -- Borderlands 2 (Pendiente)
(11, 83, 1), -- The Stanley Parable (Cinta Azul)
(11, 85, 2), -- Doom (Terminado)
(11, 91, 4), -- Plants vs. Zombies: Game of the Year (Oculto)
(12, 4, 1),  -- Monster Hunter Rise (Cinta Azul)
(12, 7, 2),  -- Terraria (Terminado)
(12, 14, 2), -- Dying Light (Terminado)
(12, 15, 3), -- Vampire Survivors (Pendiente)
(12, 27, 2), -- Risk of Rain 2 (Terminado)
(12, 28, 5), -- The Binding of Isaac: Rebirth (No Instalado)
(12, 30, 3), -- Brotato (Pendiente)
(12, 32, 3), -- Code Vein (Pendiente)
(12, 33, 6), -- Monster Hunter Wilds (Wishlist)
(12, 35, 1), -- Monster Hunter World (Cinta Azul)
(12, 68, 6), -- KINGDOM HEARTS -HD 1.5+2.5 ReMIX- (Wishlist)
(12, 75, 5), -- Titan Quest (No Instalado)
(12, 92, 6), -- Risk of Rain Returns (Wishlist)
(12, 93, 3), -- Grim Dawn (Pendiente)
(12, 96, 5), -- Cat Quest III (No Instalado)
(13, 1, 1),  -- Elden Ring (Cinta Azul)
(13, 2, 3),  -- Baldur's Gate 3 (Pendiente)
(13, 6, 3),  -- Cyberpunk 2077 (Pendiente)
(13, 9, 2),  -- To the Moon (Terminado)
(13, 19, 2), -- The Witcher 3: Wild Hunt (Terminado)
(13, 24, 6), -- Disco Elysium (Wishlist)
(13, 40, 1), -- God of War (Cinta Azul)
(13, 41, 2), -- Red Dead Redemption 2 (Terminado)
(13, 49, 2), -- Ori and the Blind Forest (Terminado)
(13, 55, 1), -- Hollow Knight (Cinta Azul)
(13, 56, 2), -- GRIS (Terminado)
(13, 70, 6), -- Nine Sols (Wishlist)
(13, 71, 3), -- Detroit: Become Human (Pendiente)
(13, 77, 5), -- Mafia: Definitive Edition (No Instalado)
(13, 88, 6), -- Tails of Iron 2: Whiskers of Winter (Wishlist)
(14, 17, 5), -- Subnautica (No Instalado)
(14, 21, 5), -- RimWorld (No Instalado)
(14, 22, 6), -- Factorio (Wishlist)
(14, 29, 3), -- Cookie Clicker (Pendiente)
(14, 37, 5), -- Cities: Skylines (No Instalado)
(14, 45, 6), -- Satisfactory (Wishlist)
(14, 57, 5), -- Stellaris (No Instalado)
(14, 58, 6), -- Cities: Skylines II (Wishlist)
(14, 59, 3), -- Mount & Blade II: Bannerlord (Pendiente)
(14, 69, 4), -- Just Cause 3 (Oculto)
(14, 79, 5), -- XCOM 2 (No Instalado)
(14, 80, 4), -- Cities in Motion (Oculto)
(14, 81, 3), -- Euro Truck Simulator 2 (Pendiente)
(14, 94, 5), -- Cat Quest (No Instalado)
(14, 95, 6), -- Cat Quest II (Wishlist)
(15, 5, 1),  -- Fallout: New Vegas (Cinta Azul)
(15, 17, 2), -- Subnautica (Terminado)
(15, 36, 5), -- Halo: The Master Chief Collection (No Instalado)
(15, 43, 1), -- Project Zomboid (Cinta Azul)
(15, 44, 2), -- The Forest (Terminado)
(15, 48, 3), -- Barotrauma (Pendiente)
(15, 50, 4), -- BattleBit Remastered (Oculto)
(15, 54, 2), -- Amnesia: The Dark Descent (Terminado)
(15, 61, 1), -- Metro Exodus (Cinta Azul)
(15, 82, 2), -- Outlast (Terminado)
(15, 86, 5), -- Battlefield 1 (No Instalado)
(15, 89, 3), -- Dead Space (Pendiente)
(15, 90, 6), -- Subnautica: Below Zero (Wishlist)
(15, 98, 4), -- The Binding of Isaac (Oculto)
(15, 100, 3); -- Kingdom Two Crowns (Pendiente)

SELECT * FROM catalogo_usuarios;


INSERT IGNORE INTO logros_usuarios
(fk_usuario, fk_logro)
VALUES
(1, 7),
(1, 8),
(1, 9),
(1,28),
(1,29),
(1,62),
(1,63),
(1,138),
(1,139),
(1,172),
(1,173),
(1,188),
(2, 1),
(2, 2),
(2, 11),
(2, 15),
(2, 36),
(2, 78),
(2, 82),
(2, 108),
(2, 109),
(2, 126),
(2, 134),
(2, 168),
(3, 5),
(3, 6),
(3, 20),
(3, 24),
(3, 40),
(3, 41),
(3, 42),
(3, 60),
(3, 88),
(3, 112),
(3, 132),
(3, 133),
(3, 156),
(4, 18),
(4, 32),
(4, 44),
(4, 45),
(4, 50),
(4, 52),
(4, 53),
(4, 74),
(4, 76),
(4, 84),
(4, 98),
(4, 196),
(4, 197),
(5, 3),
(5, 34),
(5, 48),
(5, 49),
(5, 108),
(5, 110),
(5, 140),
(5, 141),
(5, 154),
(5, 162),
(5, 180),
(5, 181),
(5, 198),
(6, 13),
(6, 26),
(6, 28),
(6, 29),
(6, 38),
(6, 54),
(6, 55),
(6, 56),
(6, 58),
(6, 59),
(6, 82),
(6, 128),
(6, 176),
(7, 11),
(7, 12),
(7, 30),
(7, 62),
(7, 70),
(7, 71),
(7, 96),
(7, 124),
(7, 130),
(7, 164),
(7, 166),
(8, 7),
(8, 8),
(8, 9),
(8, 17),
(8, 36),
(8, 37),
(8, 68),
(8, 80),
(8, 102),
(8, 106),
(8, 144),
(9, 1),
(9, 15),
(9, 16),
(9, 38),
(9, 39),
(9, 48),
(9, 82),
(9, 104),
(9, 124),
(9, 125),
(9, 126),
(9, 132),
(9, 138),
(9, 172),
(10, 5),
(10, 6),
(10, 18),
(10, 22),
(10, 23),
(10, 44),
(10, 50),
(10, 74),
(10, 75),
(10, 86),
(10, 92),
(10, 100),
(10, 146),
(11, 9),
(11, 20),
(11, 21),
(11, 24),
(11, 30),
(11, 31),
(11, 60),
(11, 118),
(11, 122),
(11, 144),
(11, 154),
(11, 164),
(11, 165),
(11, 168),
(11, 180),
(12, 7),
(12, 8),
(12, 13),
(12, 26),
(12, 28),
(12, 52),
(12, 58),
(12, 62),
(12, 68),
(12, 69),
(12, 184),
(13, 1),
(13, 2),
(13, 3),
(13, 11),
(13, 17),
(13, 36),
(13, 78),
(13, 79),
(13, 80),
(13, 96),
(13, 108),
(13, 109),
(13, 110),
(13, 140),
(14, 56),
(14, 116),
(14, 136),
(14, 158),
(14, 160),
(15, 9),
(15, 10),
(15, 32),
(15, 84),
(15, 85),
(15, 86),
(15, 94),
(15, 98),
(15, 106),
(15, 120),
(15, 121),
(15, 162),
(15, 176),
(15, 194),
(15, 198);

SELECT * FROM logros_usuarios;





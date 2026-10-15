-- =========================================================================
-- BLOQUE 1: REFRANES DEL 1 AL 10 (SERIE_1)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (1, 'Haz el bien', 'y no mires a quien.', 'SERIE_1'),
                                                                (2, 'Año de nieves', 'año de bienes.', 'SERIE_1'),
                                                                (3, 'Cada día un grano pon', 'y harás un montón.', 'SERIE_1'),
                                                                (4, 'De la mar el mero', 'y de la tierra el cordero.', 'SERIE_1'),
                                                                (5, 'Antes de hacer nada', 'consúltalo con la almohada.', 'SERIE_1'),
                                                                (6, 'A caballo regalado', 'no le mires el diente.', 'SERIE_1'),
                                                                (7, 'Buenas palabras y buenos modales', 'todas las puertas abren.', 'SERIE_1'),
                                                                (8, 'Nunca llueve', 'a gusto de todos.', 'SERIE_1'),
                                                                (9, 'Ningún jorobado', 'se ve su joroba.', 'SERIE_1'),
                                                                (10, 'El aire convierte', 'el vino en vinagre.', 'SERIE_1');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (1, 1, 'y no mires a quien.'), (2, 1, 'y no mires atrás.'), (3, 1, 'y busca tu recompensa.'),
                                                             (4, 2, 'año de bienes.'), (5, 2, 'año de males.'), (6, 2, 'año de escasez.'),
                                                             (7, 3, 'y harás un montón.'), (8, 3, 'y llenarás el granero.'), (9, 3, 'y verás el resultado.'),
                                                             (10, 4, 'y de la tierra el cordero.'), (11, 4, 'y de la huerta el melón.'), (12, 4, 'y del monte el jabalí.'),
                                                             (13, 5, 'consúltalo con la almohada.'), (14, 5, 'piénsalo dos veces.'), (15, 5, 'busca un buen consejo.'),
                                                             (16, 6, 'no le mires el diente.'), (17, 6, 'no le mires el pelo.'), (18, 6, 'agradece el presente.'),
                                                             (19, 7, 'todas las puertas abren.'), (20, 7, 'muchas puertas cierran.'), (21, 7, 'poco valen sin dinero.'),
                                                             (22, 8, 'a gusto de todos.'), (23, 8, 'como a uno le gusta.'), (24, 8, 'sin que truene.'),
                                                             (25, 9, 'se ve su joroba.'), (26, 9, 'conoce su defecto.'), (27, 9, 'admite su error.'),
                                                             (28, 10, 'el vino en vinagre.'), (29, 10, 'el agua en hielo.'), (30, 10, 'el oro en ceniza.');

-- =========================================================================
-- BLOQUE 2: REFRANES DEL 11 AL 20 (SERIE_1)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (11, 'A falta de pan', 'buenas son tortas.', 'SERIE_1'),
                                                                (12, 'Bueno y breve', 'dos veces bueno.', 'SERIE_1'),
                                                                (13, 'Un sitio para cada cosa', 'y cada cosa en su sitio.', 'SERIE_1'),
                                                                (14, 'En cada refrán', 'tienes una verdad.', 'SERIE_1'),
                                                                (15, 'El borriquillo por delante', 'para que no se espante.', 'SERIE_1'),
                                                                (16, 'A buen entendedor', 'pocas palabras bastan.', 'SERIE_1'),
                                                                (17, 'Rectificar', 'es de sabios.', 'SERIE_1'),
                                                                (18, 'Cada maestrillo', 'tiene su librillo.', 'SERIE_1'),
                                                                (19, 'Más vale tarde', 'que nunca.', 'SERIE_1'),
                                                                (20, 'A lo hecho', 'pecho.', 'SERIE_1');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (31, 11, 'buenas son tortas.'), (32, 11, 'buenas son migas.'), (33, 11, 'bueno es comer poco.'),
                                                             (34, 12, 'dos veces bueno.'), (35, 12, 'más vale tarde.'), (36, 12, 'poco dura en casa.'),
                                                             (37, 13, 'y cada cosa en su sitio.'), (38, 13, 'y nada fuera de lugar.'), (39, 13, 'para cada persona.'),
                                                             (40, 14, 'tienes una verdad.'), (41, 14, 'hay una mentira.'), (42, 14, 'se esconde un secreto.'),
                                                             (43, 15, 'para que no se espante.'), (44, 15, 'para que guíe el camino.'), (45, 15, 'para que cargue con todo.'),
                                                             (46, 16, 'pocas palabras bastan.'), (47, 16, 'muchas explicaciones sobran.'), (48, 16, 'buen consejo le espera.'),
                                                             (49, 17, 'es de sabios.'), (50, 17, 'es de necios.'), (51, 17, 'es de valientes.'),
                                                             (52, 18, 'tiene su librillo.'), (53, 18, 'tiene su maña.'), (54, 18, 'busca su camino.'),
                                                             (55, 19, 'que nunca.'), (56, 19, 'que mal hecho.'), (57, 19, 'si hay buena gana.'),
                                                             (58, 20, 'pecho.'), (59, 20, 'calma y paciencia.'), (60, 20, 'remedio.');

-- =========================================================================
-- BLOQUE 3: REFRANES DEL 21 AL 30 (SERIE_1)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (21, 'A cada pajarillo', 'le gusta su nidillo.', 'SERIE_1'),
                                                                (22, 'Paso a paso', 'se va lejos.', 'SERIE_1'),
                                                                (23, 'No hay peor sordo', 'que el que no quiere oír.', 'SERIE_1'),
                                                                (24, 'Ojos que no ven', 'corazón que no siente.', 'SERIE_1'),
                                                                (25, 'Salió peor el remedio', 'que la enfermedad.', 'SERIE_1'),
                                                                (26, 'Honra merece', 'quien a los suyos se parece.', 'SERIE_1'),
                                                                (27, 'No por mucho madrugar', 'amanece más temprano.', 'SERIE_1'),
                                                                (28, 'Hombre prevenido', 'vale por dos.', 'SERIE_1'),
                                                                (29, 'Agua que no has de beber', 'déjala correr.', 'SERIE_1'),
                                                                (30, 'La fe', 'mueve montañas.', 'SERIE_1');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (61, 21, 'le gusta su nidillo.'), (62, 21, 'su rama y su brillo.'), (63, 21, 'su cantar sencillo.'),
                                                             (64, 22, 'se va lejos.'), (65, 22, 'se llega antes.'), (66, 22, 'se cruza el world.'),
                                                             (67, 23, 'que el que no quiere oír.'), (68, 23, 'que el que duerme.'), (69, 23, 'que el que habla solo.'),
                                                             (70, 24, 'corazón que no siente.'), (71, 24, 'mente que no recuerda.'), (72, 24, 'alma que no sufre.'),
                                                             (73, 25, 'que la enfermedad.'), (74, 25, 'que el propio mal.'), (75, 25, 'que el dolor.'),
                                                             (76, 26, 'quien a los suyos se parece.'), (77, 26, 'quien bien vive.'), (78, 26, 'quien ayuda al prójimo.'),
                                                             (79, 27, 'amanece más temprano.'), (80, 27, 'se trabaja mejor.'), (81, 27, 'se gana más dinero.'),
                                                             (82, 28, 'vale por dos.'), (83, 28, 'teme a la tormenta.'), (84, 28, 'nunca sufre pérdidas.'),
                                                             (85, 29, 'déjala correr.'), (86, 29, 'no la ensucies.'), (87, 29, 'guárdala en un tonel.'),
                                                             (88, 30, 'mueve montañas.'), (89, 30, 'todo lo alcanza.'), (90, 30, 'abre los cielos.');

-- =========================================================================
-- BLOQUE 4: REFRANES DEL 31 AL 40 (SERIE_1)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (31, 'Nunca es tarde', 'si la dicha es buena.', 'SERIE_1'),
                                                                (32, 'Manitas que no dais', '¿qué esperáis?', 'SERIE_1'),
                                                                (33, 'Cada palo', 'que aguante su vela.', 'SERIE_1'),
                                                                (34, 'Juego y bebida', 'casa perdida.', 'SERIE_1'),
                                                                (35, 'El saber', 'no ocupa lugar.', 'SERIE_1'),
                                                                (36, 'Si afán tienes de llegar', 'despacito debes andar.', 'SERIE_1'),
                                                                (37, 'Boca que dice verdades', 'temida es en todas partes.', 'SERIE_1'),
                                                                (38, 'Cada uno en su casa', 'y Dios en la de todos.', 'SERIE_1'),
                                                                (39, 'Hablando', 'se entiende la gente.', 'SERIE_1'),
                                                                (40, 'Amor con amor', 'se paga.', 'SERIE_1');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (91, 31, 'si la dicha es buena.'), (92, 31, 'para empezar de nuevo.'), (93, 31, 'si hay buena voluntad.'),
                                                             (94, 32, '¿qué esperáis?'), (95, 32, '¿qué recibís?'), (96, 32, '¿qué guardáis?'),
                                                             (97, 33, 'que aguante su vela.'), (98, 33, 'que soporte su peso.'), (99, 33, 'que cargue su cruz.'),
                                                             (100, 34, 'casa perdida.'), (101, 34, 'ruina garantizada.'), (102, 34, 'vida arruinada.'),
                                                             (103, 35, 'no ocupa lugar.'), (104, 35, 'pesa en la mente.'), (105, 35, 'cuesta mucho dinero.'),
                                                             (106, 36, 'despacito debes andar.'), (107, 36, 'corre sin parar.'), (108, 36, 'mira bien el camino.'),
                                                             (109, 37, 'temida es en todas partes.'), (110, 37, 'sola se queda.'), (111, 37, 'busca enemigos.'),
                                                             (112, 38, 'y Dios en la de todos.'), (113, 38, 'y cada cual con lo suyo.'), (114, 38, 'y paz para el mundo.'),
                                                             (115, 39, 'se entiende la gente.'), (116, 39, 'se arreglan las cosas.'), (117, 39, 'se evitan problemas.'),
                                                             (118, 40, 'se paga.'), (119, 40, 'se cultiva.'), (120, 40, 'se alimenta.');

-- =========================================================================
-- BLOQUE 5: REFRANES DEL 41 AL 50 (SERIE_1)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (41, '¿A dónde vas Vicente?', 'A donde va the gente.', 'SERIE_1'),
                                                                (42, 'Si miras mucho atrás', 'a ninguna parte llegarás.', 'SERIE_1'),
                                                                (43, 'No hay mal', 'que por bien no venga.', 'SERIE_1'),
                                                                (44, 'De ninguno has de decir', 'lo que de ti mismo no quieras oír.', 'SERIE_1'),
                                                                (45, 'Dime con quien andas', 'y te diré quien eres.', 'SERIE_1'),
                                                                (46, 'A grandes males', 'grandes remedios.', 'SERIE_1'),
                                                                (47, 'Hoy por ti', 'mañana por mí.', 'SERIE_1'),
                                                                (48, 'Gato con guantes', 'no caza ratones.', 'SERIE_1'),
                                                                (49, 'Dime de qué presumes', 'y te diré de qué careces.', 'SERIE_1'),
                                                                (50, 'El dinero llama al ladrón', 'como el queso al ratón.', 'SERIE_1');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (121, 41, 'A donde va la gente.'), (122, 41, 'A buscar la fuente.'), (123, 41, 'A comprar caliente.'),
                                                             (124, 42, 'a ninguna parte llegarás.'), (125, 42, 'el camino perderás.'), (126, 42, 'tropiezas y caerás.'),
                                                             (127, 43, 'que por bien no venga.'), (128, 43, 'que dure cien años.'), (129, 43, 'sin solución.'),
                                                             (130, 44, 'lo que de ti mismo no quieras oír.'), (131, 44, 'lo que no puedas probar.'), (132, 44, 'lo que pueda doler.'),
                                                             (133, 45, 'y te diré quien eres.'), (134, 45, 'y te diré qué piensas.'), (135, 45, 'y sabré tus mañas.'),
                                                             (136, 46, 'grandes remedios.'), (137, 46, 'fuertes decisiones.'), (138, 46, 'valientes soluciones.'),
                                                             (139, 47, 'mañana por mí.'), (140, 47, 'y siempre por todos.'), (141, 47, 'y Dios por delante.'),
                                                             (142, 48, 'no caza ratones.'), (143, 48, 'no atrapa nada.'), (144, 48, 'pierde su paciencia.'),
                                                             (145, 49, 'y te diré de qué careces.'), (146, 49, 'y te diré lo que vales.'), (147, 49, 'y sabré tu verdad.'),
                                                             (148, 50, 'como el queso al ratón.'), (149, 50, 'como el fuego al carbón.'), (150, 50, 'como la flor al abejón.');

-- =========================================================================
-- BLOQUE 6: REFRANES DEL 51 AL 60 (SERIE_1)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (51, 'Más se consigue lamiendo', 'que mordiendo.', 'SERIE_1'),
                                                                (52, 'Cuando las barbas de tu vecino veas pelar', 'pon las tuyas a remojar.', 'SERIE_1'),
                                                                (53, 'El amor', 'es ciego.', 'SERIE_1'),
                                                                (54, 'Quien se fue a Sevilla', 'perdió su silla.', 'SERIE_1'),
                                                                (55, 'No es oro', 'todo lo que reluce.', 'SERIE_1'),
                                                                (56, 'El ojo del amo', 'engorda al caballo.', 'SERIE_1'),
                                                                (57, 'Más hace el que quiere', 'que el que puede.', 'SERIE_1'),
                                                                (58, 'La avaricia', 'rompe el saco.', 'SERIE_1'),
                                                                (59, '¿Dónde tiene mi niño lo feo', 'que no lo veo?', 'SERIE_1'),
                                                                (60, 'El espejo y la buena amistad', 'siempre dicen la verdad.', 'SERIE_1');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (151, 51, 'que mordiendo.'), (152, 51, 'que pidiendo.'), (153, 51, 'que gritando.'),
                                                             (154, 52, 'pon las tuyas a remojar.'), (155, 52, 'échate a temblar.'), (156, 52, 'sal a ayudar.'),
                                                             (157, 53, 'es ciego.'), (158, 53, 'todo lo puede.'), (159, 53, 'no tiene fin.'),
                                                             (160, 54, 'perdió su silla.'), (161, 54, 'perdió su lugar.'), (162, 54, 'no vuelve más.'),
                                                             (163, 55, 'todo lo que reluce.'), (164, 55, 'lo que brilla en el sol.'), (165, 55, 'lo que tiene valor.'),
                                                             (166, 56, 'engorda al caballo.'), (167, 56, 'cuida el ganado.'), (168, 56, 'protege la hacienda.'),
                                                             (169, 57, 'que el que puede.'), (170, 57, 'que el que sabe.'), (171, 57, 'que el que tiene.'),
                                                             (172, 58, 'rompe el saco.'), (173, 58, 'aprieta el puño.'), (174, 58, 'pierde el juicio.'),
                                                             (175, 59, 'que no lo veo?'), (176, 59, 'que está tan hermoso?'), (177, 59, 'si es un primor?'),
                                                             (178, 60, 'siempre dicen la verdad.'), (179, 60, 'nunca mienten jamás.'), (180, 60, 'reflejan el alma.');

-- =========================================================================
-- BLOQUE 7: REFRANES DEL 61 AL 70 (SERIE_1)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (61, 'Agua pasada', 'no mueve molino.', 'SERIE_1'),
                                                                (62, 'Bromas pesadas', 'nunca sean dadas.', 'SERIE_1'),
                                                                (63, 'Caridad y amor', 'sin tambor', 'SERIE_1'),
                                                                (64, 'De buena madre', 'buen hijo.', 'SERIE_1'),
                                                                (65, 'Mañana', 'será otro día.', 'SERIE_1'),
                                                                (66, 'Agua que huela', 'no la bebas.', 'SERIE_1'),
                                                                (67, 'Dos no riñen', 'si uno no quiere.', 'SERIE_1'),
                                                                (68, 'A palabras necias', 'oídos sordos.', 'SERIE_1'),
                                                                (69, 'De querer ganar mucho trabajando poco', 'vienen todos los males.', 'SERIE_1'),
                                                                (70, 'A río revuelto', 'ganancia de pescadores.', 'SERIE_1');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (181, 61, 'no mueve molino.'), (182, 61, 'no apaga la sed.'), (183, 61, 'no llena el río.'),
                                                             (184, 62, 'nunca sean dadas.'), (185, 62, 'deben evitarse.'), (186, 62, 'traen malos ratos.'),
                                                             (187, 63, 'sin tambor'), (188, 63, 'con gran valor'), (189, 63, 'en silencio mejor'),
                                                             (190, 64, 'buen hijo.'), (191, 64, 'noble destino.'), (192, 64, 'santo camino.'),
                                                             (193, 65, 'será otro día.'), (194, 65, 'habrá más suerte.'), (195, 65, 'brillará el sol.'),
                                                             (196, 66, 'no la bebas.'), (197, 66, 'no la toques.'), (198, 66, 'apártala de ti.'),
                                                             (199, 67, 'si uno no quiere.'), (200, 67, 'si hay concordia.'), (201, 67, 'si hay buen trato.'),
                                                             (202, 68, 'oídos sordos.'), (203, 68, 'mala respuesta.'), (204, 68, 'ningún caso.'),
                                                             (205, 69, 'vienen todos los males.'), (206, 69, 'surgen las ruinas.'), (207, 69, 'crecen las deudas.'),
                                                             (208, 70, 'ganancia de pescadores.'), (209, 70, 'alegría de listillos.'), (210, 70, 'buena pesca.');

-- =========================================================================
-- BLOQUE 8: REFRANES DEL 71 AL 80 (SERIE_1)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (71, 'Afortunado en el juego', 'desafortunado en amores.', 'SERIE_1'),
                                                                (72, 'Bromitas', 'poquitas.', 'SERIE_1'),
                                                                (73, 'Una buena capa', 'todo lo tapa.', 'SERIE_1'),
                                                                (74, 'Preguntando', 'se llega a Roma.', 'SERIE_1'),
                                                                (75, 'Ni sábado sin sol', 'ni mocita sin amor.', 'SERIE_1'),
                                                                (76, 'A la cama no te irás', 'sin saber una cosa más.', 'SERIE_1'),
                                                                (77, 'Quien mucho abarca', 'poco aprieta.', 'SERIE_1'),
                                                                (78, 'Casa con dos puertas', 'difícil es de guardar.', 'SERIE_1'),
                                                                (79, '¿De qué te sirven tus bienes', 'si salud no tienes.', 'SERIE_1'),
                                                                (80, 'Una manzana al día', 'de médico te ahorraría.', 'SERIE_1');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (211, 71, 'desafortunado en amores.'), (212, 71, 'afortunado en dinero.'), (213, 71, 'desafortunado en la vida.'),
                                                             (214, 72, 'poquitas.'), (215, 72, 'cortitas.'), (216, 72, 'ninguna.'),
                                                             (217, 73, 'todo lo tapa.'), (218, 73, 'abriga bastante.'), (219, 73, 'esconde las penas.'),
                                                             (220, 74, 'se llega a Roma.'), (221, 74, 'se aprende el camino.'), (222, 74, 'no se equivoca uno.'),
                                                             (223, 75, 'ni mocita sin amor.'), (224, 75, 'ni campo sin pastor.'), (225, 75, 'ni día sin dolor.'),
                                                             (226, 76, 'sin saber una cosa más.'), (227, 76, 'sin cenar un poco más.'), (228, 76, 'sin rezar un poco más.'),
                                                             (229, 77, 'poco aprieta.'), (230, 77, 'nada consigue.'), (231, 77, 'pierde el control.'),
                                                             (232, 78, 'difícil es de guardar.'), (233, 78, 'nunca está en paz.'), (234, 78, 'tiene mucha ventilación.'),
                                                             (235, 79, 'si salud no tienes.'), (236, 79, 'si no compartes.'), (237, 79, 'si la vida es corta.'),
                                                             (238, 80, 'de médico te ahorraría.'), (239, 80, 'salud te daría.'), (240, 80, 'vida larga te daría.');

-- =========================================================================
-- BLOQUE 9: REFRANES DEL 81 AL 90 (SERIE_1)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (81, 'Para presumir', 'hay que sufrir.', 'SERIE_1'),
                                                                (82, 'Oveja que bala', 'bocado que pierde.', 'SERIE_1'),
                                                                (83, 'Desde chiquito', 'se ha de criar el árbol derechito.', 'SERIE_1'),
                                                                (84, 'Poderoso caballero', 'es Don Dinero.', 'SERIE_1'),
                                                                (85, 'Febrero loco', 'y abril no poco.', 'SERIE_1'),
                                                                (86, 'Nadie', 'es perfecto.', 'SERIE_1'),
                                                                (87, 'Ni firmes carta que no leas', 'ni bebas agua que no veas.', 'SERIE_1'),
                                                                (88, 'Mucho ruido', 'y pocas nueces.', 'SERIE_1'),
                                                                (89, 'Acostarse temprano y levantarse temprano', 'hacen al hombre sano.', 'SERIE_1'),
                                                                (90, 'Perro ladrador', 'poco mordedor.', 'SERIE_1');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (241, 81, 'hay que sufrir.'), (242, 81, 'hay que trabajar.'), (243, 81, 'hay que gastar.'),
                                                             (244, 82, 'bocado que pierde.'), (245, 82, 'rebaño que extravía.'), (246, 82, 'lana que regala.'),
                                                             (247, 83, 'se ha de criar el árbol derechito.'), (248, 83, 'se aprende la lección.'), (249, 83, 'se forma el carácter.'),
                                                             (250, 84, 'es Don Dinero.'), (251, 84, 'es el trabajo.'), (252, 84, 'es el estudio.'),
                                                             (253, 85, 'y abril no poco.'), (254, 85, 'y marzo ventoso.'), (255, 85, 'y mayo florido.'),
                                                             (256, 86, 'es perfecto.'), (257, 86, 'sabe lo que tiene.'), (258, 86, 'nace sabiendo.'),
                                                             (259, 87, 'ni bebas agua que no veas.'), (260, 87, 'ni aceptes lo que no veas.'), (261, 87, 'ni digas lo que no creas.'),
                                                             (262, 88, 'y pocas nueces.'), (263, 88, 'y pocas palabras.'), (264, 88, 'y poca sustancia.'),
                                                             (265, 89, 'hacen al hombre sano.'), (266, 89, 'dan salud y oro en mano.'), (267, 89, 'traen paz al ser humano.'),
                                                             (268, 90, 'poco mordedor.'), (269, 90, 'mal cazador.'), (270, 90, 'poca fuerza.');

-- =========================================================================
-- BLOQUE 10: REFRANES DEL 91 AL 100 (SERIE_2)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (91, 'Al bueno buscarás', 'y del malo te apartarás.', 'SERIE_2'),
                                                                (92, 'Ojos que no ven', 'corazón que no siente.', 'SERIE_2'),
                                                                (93, 'Cada abeja vive en su colmena', 'y no se mete en la ajena.', 'SERIE_2'),
                                                                (94, 'Quien bien te quiere', 'te hará llorar.', 'SERIE_2'),
                                                                (95, 'Quien siembra vientos', 'cosecha tempestades.', 'SERIE_2'),
                                                                (96, 'En boca cerrada', 'no entran moscas.', 'SERIE_2'),
                                                                (97, 'Más vale pájaro en mano', 'que ciento volando.', 'SERIE_2'),
                                                                (98, 'El tiempo vuela', 'que se las pelas.', 'SERIE_2'),
                                                                (99, 'Antes se alcanza al mentiroso', 'que al cojo.', 'SERIE_2'),
                                                                (100, 'No hay mejor lotería', 'que el trabajo y una buena economía.', 'SERIE_2');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (271, 91, 'y del malo te apartarás.'), (272, 91, 'y con él te quedarás.'), (273, 91, 'y nunca le fallarás.'),
                                                             (274, 92, 'corazón que no siente.'), (275, 92, 'mente que no recuerda.'), (276, 92, 'vida que no duele.'),
                                                             (277, 93, 'y no se mete en la ajena.'), (278, 93, 'y busca su propia pena.'), (279, 93, 'y trabaja sin cadena.'),
                                                             (280, 94, 'te hará llorar.'), (281, 94, 'te dará su pan.'), (282, 94, 'te enseñará a cantar.'),
                                                             (283, 95, 'cosecha tempestades.'), (284, 95, 'recoge tormentas.'), (285, 95, 'multiplica sus males.'),
                                                             (286, 96, 'no entran moscas.'), (287, 96, 'hay paz sincera.'), (288, 96, 'no hay mentiras.'),
                                                             (289, 97, 'que ciento volando.'), (290, 97, 'que ver pasar el año.'), (291, 97, 'que un tesoro lejano.'),
                                                             (292, 98, 'que se las pelas.'), (293, 98, 'sin mirar atrás.'), (294, 98, 'como pluma en el mar.'),
                                                             (295, 99, 'que al cojo.'), (296, 99, 'que al corredor.'), (297, 99, 'que al despistado.'),
                                                             (298, 100, 'que el trabajo y una buena economía.'), (299, 100, 'que nacer con buena guía.'), (300, 100, 'que esperar la suerte mía.');

-- =========================================================================
-- BLOQUE 11: REFRANES DEL 101 AL 110 (SERIE_2)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (101, 'A las diez en la cama estés;', 'si puede ser antes, que no sea después.', 'SERIE_2'),
                                                                (102, 'Cuerpo en la cama', 'si no duerme, reposa.', 'SERIE_2'),
                                                                (103, 'De buen caldo', 'buenas sopas.', 'SERIE_2'),
                                                                (104, 'Haz y deja hacer', 'en paz.', 'SERIE_2'),
                                                                (105, 'El que viene no llega', 'y el que espera, desespera.', 'SERIE_2'),
                                                                (106, 'Antes de que tomes casa en que morar', 'mira la vecindad.', 'SERIE_2'),
                                                                (107, 'Cuando promete la persona honrada', 'queda obligada.', 'SERIE_2'),
                                                                (108, 'Rectificar', 'es de sabios.', 'SERIE_2'),
                                                                (109, 'En boca cerrada', 'no entran moscas.', 'SERIE_2'),
                                                                (110, 'La mentira busca el rincón', 'la verdad, la luz del sol.', 'SERIE_2');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (301, 101, 'si puede ser antes, que no sea después.'), (302, 101, 'si no quieres tener estrés.'), (303, 101, 'para descansar y reponerte bien.'),
                                                             (304, 102, 'si no duerme, reposa.'), (305, 102, 'si no descansa, desmaya.'), (306, 102, 'si no sueña, se aburre.'),
                                                             (307, 103, 'buenas sopas.'), (308, 103, 'buena salud.'), (309, 103, 'buena compañía.'),
                                                             (310, 104, 'en paz.'), (311, 104, 'con cuidado.'), (312, 104, 'con sabiduría.'),
                                                             (313, 105, 'y el que espera, desespera.'), (314, 105, 'y el que sale se tropieza.'), (315, 105, 'y el que mira se marea.'),
                                                             (316, 106, 'mira la vecindad.'), (317, 106, 'paga la mitad.'), (318, 106, 'piensa en descansar.'),
                                                             (319, 107, 'queda obligada.'), (320, 107, 'cumple ilusionada.'), (321, 107, 'deja la duda apartada.'),
                                                             (322, 108, 'es de sabios.'), (323, 108, 'es de necios.'), (324, 108, 'es de cobardes.'),
                                                             (325, 109, 'no entran moscas.'), (326, 109, 'se guardan secretos.'), (327, 109, 'no hay falsos respetos.'),
                                                             (328, 110, 'la verdad, la luz del sol.'), (329, 110, 'el engaño y el dolor.'), (330, 110, 'la sombra de la traición.');

-- =========================================================================
-- BLOQUE 12: REFRANES DEL 111 AL 120 (SERIE_2)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (111, 'Al buen segador', 'nunca se le olvida la hoz.', 'SERIE_2'),
                                                                (112, 'El que la sigue', 'la consigue.', 'SERIE_2'),
                                                                (113, 'De tal palo', 'tal astilla.', 'SERIE_2'),
                                                                (114, 'El sordo de moda', 'no oye más que lo que le acomoda.', 'SERIE_2'),
                                                                (115, 'Juntos por el mundo van', 'el bien y el mal.', 'SERIE_2'),
                                                                (116, 'Al buen trabajador', 'todo le vale.', 'SERIE_2'),
                                                                (117, 'No hay mal', 'que cien años dure.', 'SERIE_2'),
                                                                (118, 'Tanto va el cántaro a la fuente', 'que al final se rompe.', 'SERIE_2'),
                                                                (119, 'El sueño es media vida', 'y la otra media, la comida.', 'SERIE_2'),
                                                                (120, 'Juego y bebida', 'casa perdida.', 'SERIE_2');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (331, 111, 'nunca se le olvida la hoz.'), (332, 111, 'nunca le falta labor.'), (333, 111, 'siempre le sobra calor.'),
                                                             (334, 112, 'la consigue.'), (335, 112, 'la disfruta.'), (336, 112, 'la termina.'),
                                                             (337, 113, 'tal astilla.'), (338, 113, 'tal madera.'), (339, 113, 'tal rama entera.'),
                                                             (340, 114, 'no oye más que lo que le acomoda.'), (341, 114, 'escucha la peor nota.'), (342, 114, 'siempre grita y alborota.'),
                                                             (343, 115, 'el bien y el mal.'), (344, 115, 'la dicha y el pecar.'), (345, 115, 'el llanto y el cantar.'),
                                                             (346, 116, 'todo le vale.'), (347, 116, 'nada le sale.'), (348, 116, 'siempre le sale.'),
                                                             (349, 117, 'que cien años dure.'), (350, 117, 'que no se cure.'), (351, 117, 'que el tiempo no cure.'),
                                                             (352, 118, 'que al final se rompe.'), (353, 118, 'que se desborda.'), (354, 118, 'que el agua se agota.'),
                                                             (355, 119, 'y la otra media, la comida.'), (356, 119, 'y la otra, la bebida.'), (357, 119, 'y el resto, la guarida.'),
                                                             (358, 120, 'casa perdida.'), (359, 120, 'vida prohibida.'), (360, 120, 'alma empobrecida.');

-- =========================================================================
-- BLOQUE 13: REFRANES DEL 121 AL 130 (SERIE_2)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (121, 'A quien tiene malas pulgas', 'no le vayas con burla.', 'SERIE_2'),
                                                                (122, 'Deja la cama al ser el día', 'y vivirás con alegría.', 'SERIE_2'),
                                                                (123, 'El oro hace poderosos', 'pero no dichosos.', 'SERIE_2'),
                                                                (124, 'Unos por otros', 'la casa sin barrer.', 'SERIE_2'),
                                                                (125, 'Hombre bien vestido', 'en todas partes bien recibido.', 'SERIE_2'),
                                                                (126, 'La avaricia', 'rompe el saco.', 'SERIE_2'),
                                                                (127, 'No sabes lo que tienes', 'hasta que lo pierdes.', 'SERIE_2'),
                                                                (128, 'El pobre da lo poco que tiene;', 'el rico, todo para sí lo quiere.', 'SERIE_2'),
                                                                (129, 'Hablando, perderás;', 'oyendo, ganarás.', 'SERIE_2'),
                                                                (130, 'Alegrías y pesares', 'vendrán sin que los buscares.', 'SERIE_2');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (361, 121, 'no le vayas con burla.'), (362, 121, 'no le busques la ruina.'), (363, 121, 'no le ofrezcas harina.'),
                                                             (364, 122, 'y vivirás con alegría.'), (365, 122, 'y tendrás buena saludía.'), (366, 122, 'y verás la luz fría.'),
                                                             (367, 123, 'pero no dichosos.'), (368, 123, 'ni generosos.'), (369, 123, 'ni cautelosos.'),
                                                             (370, 124, 'la casa sin barrer.'), (371, 124, 'el campo sin sembrar.'), (372, 124, 'el mundo sin mover.'),
                                                             (373, 125, 'en todas partes bien recibido.'), (374, 125, 'tiene el camino prohibido.'), (375, 125, 'sale siempre prevenido.'),
                                                             (376, 126, 'rompe el saco.'), (377, 126, 'cierra el paso.'), (378, 126, 'nubla el espacio.'),
                                                             (379, 127, 'hasta que lo pierdes.'), (380, 127, 'hasta que lo vendes.'), (381, 127, 'hasta que lo ofreces.'),
                                                             (382, 128, 'el rico, todo para sí lo quiere.'), (383, 128, 'el avaro su fortuna esconde.'), (384, 128, 'el sabio de nadie responde.'),
                                                             (385, 129, 'oyendo, ganarás.'), (386, 129, 'callando, vivirás.'), (387, 129, 'pensando, sabrás.'),
                                                             (388, 130, 'vendrán sin que los buscares.'), (389, 130, 'crecerán por los lagares.'), (390, 130, 'traerán malos pesares.');

-- =========================================================================
-- BLOQUE 14: REFRANES DEL 131 AL 140 (SERIE_2)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (131, 'Ir contra la corriente', 'casi nunca es conveniente.', 'SERIE_2'),
                                                                (132, 'Quien siembra vientos', 'cosecha tempestades.', 'SERIE_2'),
                                                                (133, 'Más sabe el diablo por viejo', 'que por diablo.', 'SERIE_2'),
                                                                (134, 'Más vale solo', 'que mal acompañado.', 'SERIE_2'),
                                                                (135, 'La buena lectura', 'distrae, enseña y cura.', 'SERIE_2'),
                                                                (136, 'Después de la leche', 'agua eches.', 'SERIE_2'),
                                                                (137, 'A mal tiempo', 'buena cara.', 'SERIE_2'),
                                                                (138, 'Diez hijos de un vientre', 'y cada uno es diferente.', 'SERIE_2'),
                                                                (139, 'Marzo ventoso y abril lluvioso', 'sacan a mayo florido y hermoso.', 'SERIE_2'),
                                                                (140, 'La escasez', 'levanta el precio.', 'SERIE_2');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (391, 131, 'casi nunca es conveniente.'), (392, 131, 'es de necio permanente.'), (393, 131, 'es un viaje inútil y ausente.'),
                                                             (394, 132, 'cosecha tempestades.'), (395, 132, 'recoge soledades.'), (396, 132, 'siembra vanidades.'),
                                                             (397, 133, 'que por diablo.'), (398, 133, 'que por sabio.'), (399, 133, 'que por necio.'),
                                                             (400, 134, 'que mal acompañado.'), (401, 134, 'que triste y cansado.'), (402, 134, 'que arriesgado y atado.'),
                                                             (403, 135, 'distrae, enseña y cura.'), (404, 135, 'es una hermosa locura.'), (405, 135, 'dura lo que la cordura.'),
                                                             (406, 136, 'agua eches.'), (407, 136, 'no corras mucho.'), (408, 136, 'come un poco de sucho.'),
                                                             (409, 137, 'buena cara.'), (410, 137, 'firmeza rara.'), (411, 137, 'paciencia clara.'),
                                                             (412, 138, 'y cada uno es diferente.'), (413, 138, 'y ninguno es complaciente.'), (414, 138, 'y cada cual es prudente.'),
                                                             (415, 139, 'sacan a mayo florido y hermoso.'), (416, 139, 'traen el frío riguroso.'), (417, 139, 'visten el campo verdoso.'),
                                                             (418, 140, 'levanta el precio.'), (419, 140, 'provoca el desprecio.'), (420, 140, 'apaga el anhelo.');

-- =========================================================================
-- BLOQUE 15: REFRANES DEL 141 AL 150 (SERIE_2)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (141, 'Más vale maña', 'que fuerza.', 'SERIE_2'),
                                                                (142, 'Amar es tiempo perdido', 'si no se es correspondido.', 'SERIE_2'),
                                                                (143, 'Diez libros buenos', 'diez excelentes amigos.', 'SERIE_2'),
                                                                (144, 'Hoy por ti', 'mañana por mí.', 'SERIE_2'),
                                                                (145, 'El oficio', 'quita el vicio.', 'SERIE_2'),
                                                                (146, 'A quien espera', 'su bien le llega.', 'SERIE_2'),
                                                                (147, 'De lo bueno', 'el mundo debería estar lleno.', 'SERIE_2'),
                                                                (148, 'Dificililla es de hallar', 'una aguja en un pajar.', 'SERIE_2'),
                                                                (149, 'Hablando', 'se entiende la gente.', 'SERIE_2'),
                                                                (150, 'No hay mal', 'que por bien no venga.', 'SERIE_2');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (421, 141, 'que fuerza.'), (422, 141, 'que paciencia.'), (423, 141, 'que prudencia.'),
                                                             (424, 142, 'si no se es correspondido.'), (425, 142, 'si el corazón es dolido.'), (426, 142, 'si el alma no ha sentido.'),
                                                             (427, 143, 'diez excelentes amigos.'), (428, 143, 'diez fieles testigos.'), (429, 143, 'diez sabios abrigos.'),
                                                             (430, 144, 'mañana por mí.'), (431, 144, 'y siempre por ti.'), (432, 144, 'y nadie por mí.'),
                                                             (433, 145, 'quita el vicio.'), (434, 145, 'trae beneficio.'), (435, 145, 'da gran juicio.'),
                                                             (436, 146, 'su bien le llega.'), (437, 146, 'su suerte ruega.'), (438, 146, 'su meta entrega.'),
                                                             (439, 147, 'el mundo debería estar lleno.'), (440, 147, 'el campo está sereno.'), (441, 147, 'el corazón es bueno.'),
                                                             (442, 148, 'una aguja en un pajar.'), (443, 148, 'una perla en el mar.'), (444, 148, 'una verdad sin dudar.'),
                                                             (445, 149, 'se entiende la gente.'), (446, 149, 'se alegra el ambiente.'), (447, 149, 'se aclara la mente.'),
                                                             (448, 150, 'que por bien no venga.'), (449, 150, 'que el tiempo mantenga.'), (450, 150, 'que la dicha detenga.');

-- =========================================================================
-- BLOQUE 16: REFRANES DEL 151 AL 160 (SERIE_2)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (151, 'Jóvenes y viejos', 'todos necesitamos consejos.', 'SERIE_2'),
                                                                (152, 'Amor, con amor', 'se cura.', 'SERIE_2'),
                                                                (153, 'Vísteme despacio', 'que tengo prisa.', 'SERIE_2'),
                                                                (154, 'Haciendo y deshaciendo', 'se va aprendiendo.', 'SERIE_2'),
                                                                (155, 'Palos con gusto', 'no duelen.', 'SERIE_2'),
                                                                (156, 'Hijo mimado', 'mal educado.', 'SERIE_2'),
                                                                (157, 'Amor y dinero', 'nunca fueron compañeros.', 'SERIE_2'),
                                                                (158, 'El rico, cuanto más tiene', 'más quiere.', 'SERIE_2'),
                                                                (159, 'Hasta lo bueno cansa', 'si es en mucha abundancia.', 'SERIE_2'),
                                                                (160, 'Más vale poco', 'que nada.', 'SERIE_2');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (451, 151, 'todos necesitamos consejos.'), (452, 151, 'buscamos buenos reflejos.'), (453, 151, 'miramos viejos espejos.'),
                                                             (454, 152, 'se cura.'), (455, 152, 'se alimenta.'), (456, 152, 'se dura.'),
                                                             (457, 153, 'que tengo prisa.'), (458, 153, 'que el tiempo avisa.'), (459, 153, 'que me da risa.'),
                                                             (460, 154, 'se va aprendiendo.'), (461, 154, 'se va perdiendo.'), (462, 154, 'se va corriendo.'),
                                                             (463, 155, 'no duelen.'), (464, 155, 'no crujen.'), (465, 155, 'no influyen.'),
                                                             (466, 156, 'mal educado.'), (467, 156, 'desgraciado.'), (468, 156, 'malcriado y osado.'),
                                                             (469, 157, 'nunca fueron compañeros.'), (470, 157, 'viajan por senderos.'), (471, 157, 'tienen malos fueros.'),
                                                             (472, 158, 'más quiere.'), (473, 158, 'más pierde.'), (474, 158, 'más se defiende.'),
                                                             (475, 159, 'si es en mucha abundancia.'), (476, 159, 'si pierde la sustancia.'), (477, 159, 'si falta la ganancia.'),
                                                             (478, 160, 'que nada.'), (479, 160, 'que cosa robada.'), (480, 160, 'que granada.');

-- =========================================================================
-- BLOQUE 17: REFRANES DEL 161 AL 170 (SERIE_2)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (161, 'Dinero cambiado', 'dinero gastado.', 'SERIE_2'),
                                                                (162, 'De lo que te han dado', 'da algo al necesitado.', 'SERIE_2'),
                                                                (163, 'Dinero, ¿a dónde vas?', 'A donde hay más.', 'SERIE_2'),
                                                                (164, 'Ande yo caliente', 'ríase la gente.', 'SERIE_2'),
                                                                (165, 'Uno que madrugó una moneda se encontró', 'pero más madrugó quien la perdió.', 'SERIE_2'),
                                                                (166, 'Al mejor nadador', 'se lo lleva el río.', 'SERIE_2'),
                                                                (167, 'De los ojos nacen', 'los antojos.', 'SERIE_2'),
                                                                (168, 'El roce', 'hace el cariño.', 'SERIE_2'),
                                                                (169, 'Dios hizo el mundo para todos', 'pero lo hurtaron unos pocos.', 'SERIE_2'),
                                                                (170, 'Más vale prevenir', 'que curar.', 'SERIE_2');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (481, 161, 'dinero gastado.'), (482, 161, 'dinero robado.'), (483, 161, 'dinero prestado.'),
                                                             (484, 162, 'da algo al necesitado.'), (485, 162, 'guarda un recaudo.'), (486, 162, 'no pidas de grado.'),
                                                             (487, 163, 'A donde hay más.'), (488, 163, 'A no volver jamás.'), (489, 163, 'A gastar de más.'),
                                                             (490, 164, 'ríase la gente.'), (491, 164, 'y no sienta la corriente.'), (492, 164, 'y descanse alegremente.'),
                                                             (493, 165, 'pero más madrugó quien la perdió.'), (494, 165, 'y el dueño se la quitó.'), (495, 165, 'y el pobre se la gastó.'),
                                                             (496, 166, 'se lo lleva el río.'), (497, 166, 'le da mucho frío.'), (498, 166, 'le gana el gentío.'),
                                                             (499, 167, 'los antojos.'), (500, 167, 'los enojos.'), (501, 167, 'los despojos.'),
                                                             (502, 168, 'hace el cariño.'), (503, 168, 'engaña al niño.'), (504, 168, 'despierta el armiño.'),
                                                             (505, 169, 'pero lo hurtaron unos pocos.'), (506, 169, 'y sufren los locos.'), (507, 169, 'con diversos modos.'),
                                                             (508, 170, 'que curar.'), (509, 170, 'que lamentar.'), (510, 170, 'que esperar.');

-- =========================================================================
-- BLOQUE 18: REFRANES DEL 171 AL 180 (SERIE_2)
-- =========================================================================

-- Tabla principal: proverb
INSERT INTO proverb (id, text, correct_answer, series_type) VALUES
                                                                (171, 'Al niño, corrígele con cariño', 'con blando aliño', 'SERIE_2'),
                                                                (172, 'El sabio sabe que no sabe;', 'el necio cree que todo lo sabe.', 'SERIE_2'),
                                                                (173, 'No por mucho madrugar', 'amanece más temprano.', 'SERIE_2'),
                                                                (174, 'Lo barato', 'sale caro.', 'SERIE_2'),
                                                                (175, 'Lágrimas de heredero', 'nunca llegarán al suelo.', 'SERIE_2'),
                                                                (176, 'Horno por Navidad', 'no tiene descanso.', 'SERIE_2'),
                                                                (177, 'Haz buena labor', 'y confía en la bondad de Dios.', 'SERIE_2'),
                                                                (178, 'Antes de decir a otro: “cojo es”', 'mírate tú los pies.', 'SERIE_2'),
                                                                (179, 'Donde el gusto falta', 'nada vale el oro y la plata.', 'SERIE_2'),
                                                                (180, 'Da gracias a Dios cien veces', 'que te dio para que dieses.', 'SERIE_2');

-- Tabla secundaria: proverb_option
INSERT INTO proverb_option (id, proverb_id, option_text) VALUES
                                                             (511, 171, 'con blando aliño'), (512, 171, 'con buen armiño'), (513, 171, 'con dulce guiño'),
                                                             (514, 172, 'el necio cree que todo lo sabe.'), (515, 172, 'el ignorante a todos nos clave.'), (516, 172, 'el cuerdo de nadie se alabe.'),
                                                             (517, 173, 'amanece más temprano.'), (518, 173, 'se trabaja sano.'), (519, 173, 'se gana más grano.'),
                                                             (520, 174, 'sale caro.'), (521, 174, 'no es raro.'), (522, 174, 'deja amparo.'),
                                                             (523, 175, 'nunca llegarán al suelo.'), (524, 175, 'caerán con desvelo.'), (525, 175, 'volarán al cielo.'),
                                                             (526, 176, 'no tiene descanso.'), (527, 176, 'no apaga su brío.'), (528, 176, 'trabaja con ansia.'),
                                                             (529, 177, 'y confía en la bondad de Dios.'), (530, 177, 'y busca una buena voz.'), (531, 177, 'y apaga tu propia tos.'),
                                                             (532, 178, 'mírate tú los pies.'), (533, 178, 'mira lo que hacéis.'), (534, 178, 'respeta a quien ves.'),
                                                             (535, 179, 'nada vale el oro y la plata.'), (536, 179, 'la pobreza se desata.'), (537, 179, 'la alegría se arrebata.'),
                                                             (538, 180, 'que te dio para que dieses.'), (539, 180, 'que la vida nos sostienes.'), (540, 180, 'que la dicha nos previenes.');

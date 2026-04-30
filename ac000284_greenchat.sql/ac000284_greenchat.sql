-- phpMyAdmin SQL Dump
-- version 2.6.2
-- http://www.phpmyadmin.net
-- 
-- Servidor: localhost
-- Tiempo de generación: 29-03-2008 a las 00:37:39
-- Versión del servidor: 4.1.22
-- Versión de PHP: 4.4.4
-- 
-- Base de datos: `ac000284_greenchat`
-- 

-- --------------------------------------------------------

-- 
-- Estructura de tabla para la tabla `gc_post`
-- 

CREATE TABLE IF NOT EXISTS `gc_post` (
  `id` int(11) NOT NULL auto_increment,
  `user_id` int(11) NOT NULL default '0',
  `message` text NOT NULL,
  `posted` datetime NOT NULL default '0000-00-00 00:00:00',
  `private` enum('Y','N') NOT NULL default 'Y',
  `ip` varchar(20) NOT NULL default '',
  PRIMARY KEY  (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=292 ;

-- 
-- Volcar la base de datos para la tabla `gc_post`
-- 

INSERT INTO `gc_post` VALUES (1, 1, 'holas', '2008-02-06 14:14:25', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (2, 1, 'que onda?', '2008-02-06 14:16:23', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (3, 2, 'que acelga!', '2008-02-06 14:18:39', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (4, 2, 'sadasdad', '2008-02-06 14:18:41', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (5, 1, 'hello mike', '2008-02-06 14:19:02', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (6, 1, 'estoy buscando un dj', '2008-02-06 14:19:13', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (7, 1, 'no se que `pasa que se limpia el chat cada tanto', '2008-02-06 14:20:05', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (8, 1, '..........', '2008-02-06 14:21:04', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (9, 1, 'estas?', '2008-02-06 14:21:48', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (10, 2, 'un dj?', '2008-02-06 14:22:19', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (11, 2, 'estas chateando con un dj productor', '2008-02-06 14:22:28', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (12, 1, 'si, para una fiesta', '2008-02-06 14:22:30', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (13, 1, 'la greenfiesta', '2008-02-06 14:22:55', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (14, 1, 'esto esta bueno para antencion en linea de clientes', '2008-02-06 14:23:22', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (15, 1, 'pruebaaaa', '2008-02-06 14:24:32', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (16, 1, 'el scroll debe ir abajo', '2008-02-06 14:24:54', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (17, 1, 'hola', '2008-02-06 14:39:12', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (18, 1, 'ahora funca el scroll', '2008-02-06 14:39:43', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (19, 1, ':)))', '2008-02-06 14:39:47', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (20, 1, 'mikeeeeeee', '2008-02-06 14:40:19', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (21, 1, 'buenas', '2008-02-06 14:44:19', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (22, 1, 'tic tac', '2008-02-06 14:44:50', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (23, 1, '<?)))><', '2008-02-06 14:45:08', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (24, 1, '<big>Hola</big>', '2008-02-06 14:45:21', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (25, 1, '<span style="color:red">esto es rojo</span>', '2008-02-06 14:45:52', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (26, 3, 'bueeenas...', '2008-02-06 14:46:49', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (27, 1, 'Gero', '2008-02-06 14:46:53', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (28, 1, '100% codigo argentino!!', '2008-02-06 14:47:02', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (29, 3, 'lo desarrollaste vos al chat?', '2008-02-06 14:47:48', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (30, 1, 'esto es un prototipo nomas', '2008-02-06 14:47:49', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (31, 1, 'si', '2008-02-06 14:47:53', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (32, 1, 'es muy sencillo!! pero escalable', '2008-02-06 14:48:01', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (33, 3, 'claro, seguro', '2008-02-06 14:48:19', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (34, 1, 'dentro de poco vas a poder ponerlo en cualqueir pagina', '2008-02-06 14:48:27', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (35, 3, 'como en cualquier paguina?', '2008-02-06 14:48:52', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (36, 1, 'si, viste alguna vez los toys hechos en flash?', '2008-02-06 14:49:17', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (37, 1, 'o para poner un video de youtube', '2008-02-06 14:49:31', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (38, 3, 'si, algo ci', '2008-02-06 14:49:34', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (39, 1, 'esos que copias y pegas un codigo?', '2008-02-06 14:49:38', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (40, 1, 'bueno, algo asi,', '2008-02-06 14:49:48', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (41, 3, 'a, no...jaja.. pense q era otra cosa..', '2008-02-06 14:50:04', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (42, 1, 'esto puede servir para muchas cosas', '2008-02-06 14:50:22', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (43, 3, 'che con quien vas a la costa?', '2008-02-06 14:50:23', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (44, 1, 'una de las mas interesantes es para atender clientes que no se animan a comprar', '2008-02-06 14:50:38', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (45, 1, 'digo, para hacer un bille no?', '2008-02-06 14:50:45', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (46, 1, 'con mi novia', '2008-02-06 14:50:49', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (47, 1, 'Valeria', '2008-02-06 14:50:51', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (48, 3, 'che, empezaste hoy tus vacaciones?', '2008-02-06 14:51:25', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (49, 1, 'si', '2008-02-06 14:51:40', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (50, 1, 'vuelvo el 20', '2008-02-06 14:51:44', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (51, 1, 'para que le digo a Guille', '2008-02-06 14:52:13', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (52, 1, 'que se una', '2008-02-06 14:52:14', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (53, 1, 'estas?', '2008-02-06 14:52:23', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (54, 3, 'no esta aca guille', '2008-02-06 14:52:29', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (55, 3, 'fue al oculista creo', '2008-02-06 14:52:41', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (56, 1, 'ah', '2008-02-06 14:52:42', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (57, 1, 'chatear por aca es mas seguro que en el msn', '2008-02-06 14:53:31', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (58, 3, 'ayer viniste no?', '2008-02-06 14:53:36', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (59, 1, 'si', '2008-02-06 14:53:41', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (60, 3, 'y te dejaron empezar las vacaciones un martes? teoricamnte hay q arrancar un lunes', '2008-02-06 14:54:23', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (61, 1, 'si, pero yo le pedi a Jorge de arrancar antes porque me salio la opcion de ocupar un depto en la costa', '2008-02-06 14:54:55', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (62, 3, 'ahh.. que bien q estuviste, ', '2008-02-06 14:55:28', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (63, 1, 'si, que se yo ... se dio', '2008-02-06 14:55:47', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (64, 3, 'a ver si llega la gita en estos dias,', '2008-02-06 14:56:24', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (65, 3, 'esto es una garcha', '2008-02-06 14:56:30', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (66, 1, 'necesito vacaciones a full, sii', '2008-02-06 14:56:32', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (67, 1, 'tambien!!', '2008-02-06 14:56:34', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (68, 1, 'vayan a hablar', '2008-02-06 14:56:46', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (69, 1, 'hablando se solucionan las cosas', '2008-02-06 14:56:59', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (70, 1, 'lo que pasa es que Jorge siempre de dice "ma?ana"', '2008-02-06 14:57:18', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (71, 3, 'gaston creo que fue hace un rato, yo tambien voy a ir encegida', '2008-02-06 14:57:31', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (72, 3, 'hay mucho que hablar, entonces..ja', '2008-02-06 14:57:56', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (73, 1, 'hay que cobrar', '2008-02-06 14:58:45', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (74, 1, 'prueba de ?', '2008-02-06 14:59:28', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (75, 1, '?o', '2008-02-06 14:59:33', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (76, 1, 'hmm, acentos no funcan', '2008-02-06 14:59:40', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (77, 3, 'enie  parece q tampoco', '2008-02-06 15:00:10', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (78, 3, '?', '2008-02-06 15:00:14', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (79, 3, 'sale como signo d pregunta', '2008-02-06 15:00:32', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (80, 1, 'si', '2008-02-06 15:01:18', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (81, 1, 'y ahora?', '2008-02-06 15:02:12', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (82, 1, '&ntilde;&ntilde;', '2008-02-06 15:02:13', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (83, 1, 'ahora si', '2008-02-06 15:02:18', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (84, 1, ':D', '2008-02-06 15:02:27', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (85, 3, 'caaaapo!', '2008-02-06 15:03:07', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (86, 1, 'sabes que estaria bueno?', '2008-02-06 15:03:43', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (87, 1, 'yo ya lo estuve pensando', '2008-02-06 15:03:46', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (88, 1, 'hacer un sitio de noticias con los rss viste?', '2008-02-06 15:03:58', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (89, 1, 'y ponerle este chat para comentar las noticias', '2008-02-06 15:04:07', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (90, 3, 'che, porque green chat?', '2008-02-06 15:04:12', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (91, 1, 'bien de argentino opinologo', '2008-02-06 15:04:22', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (92, 1, 'no se, para mi es porque es un chat ecologico', '2008-02-06 15:04:40', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (93, 1, 'tambien porque apoya el uso del cannabis', '2008-02-06 15:05:04', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (94, 3, 'el logo muy bueno,', '2008-02-06 15:05:33', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (95, 3, 'jaaj', '2008-02-06 15:05:40', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (96, 3, 'ahi vino guille', '2008-02-06 15:06:00', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (97, 4, 'hola', '2008-02-06 15:09:44', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (98, 1, 'ahi guille me dijo porque tira el error al iniciar', '2008-02-06 15:09:52', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (99, 4, 'como va eso muchachos', '2008-02-06 15:09:56', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (100, 1, 'hola Guille', '2008-02-06 15:10:04', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (101, 1, 'bien', '2008-02-06 15:10:07', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (102, 1, 'estabamos probando esto, que es un chat comun ', '2008-02-06 15:10:20', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (103, 1, 'pero le voy a agregar un par cositas mas interesantes', '2008-02-06 15:10:35', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (104, 4, 'ok esta bueno la idea', '2008-02-06 15:11:25', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (105, 4, 'lo que te convendria es que cuando escribis el texto', '2008-02-06 15:11:47', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (106, 1, 'si, etsaria bueno poder escalarlo y poner todo esto en un iframe', '2008-02-06 15:11:56', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (107, 4, 'si presionas enter haga como hace4r click en chat', '2008-02-06 15:12:19', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (108, 4, 'como el msn', '2008-02-06 15:12:30', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (109, 1, 'teoricamente tiene esa funcion', '2008-02-06 15:12:46', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (110, 1, 'no lo probe con ie', '2008-02-06 15:12:53', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (111, 1, 'en ff anda', '2008-02-06 15:12:55', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (112, 4, 'ah yo toy con IE', '2008-02-06 15:13:17', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (113, 5, '&lt;b&gt;hol&lt;b&gt;', '2008-02-06 15:13:41', 'Y', '201.212.216.48');
INSERT INTO `gc_post` VALUES (114, 4, 'y por lo que veo no se esta llamando a ninguna funcion como para ver que boton apretas', '2008-02-06 15:13:51', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (115, 1, 'buenas', '2008-02-06 15:13:53', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (116, 5, '&lt;b&gt;no tira texto html?&lt;b/&gt;', '2008-02-06 15:13:59', 'Y', '201.212.216.48');
INSERT INTO `gc_post` VALUES (117, 1, 'no, se lo saque recien', '2008-02-06 15:14:13', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (118, 1, 'aver', '2008-02-06 15:14:19', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (119, 1, 'banca', '2008-02-06 15:14:20', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (120, 4, 'okas', '2008-02-06 15:15:02', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (121, 1, '&lt;span style=&quot;color:red&quot;&gt;Rojo&lt;/span&gt;', '2008-02-06 15:15:03', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (122, 1, '&lt;span style=&quot;color:red&quot;&gt;Rojo&lt;/span&gt;', '2008-02-06 15:15:23', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (123, 3, 'che si alguien sale del chat, avisa?', '2008-02-06 15:15:49', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (124, 1, '<span style="color:red">Rojo</span>', '2008-02-06 15:15:53', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (125, 1, 'no, eso lo tengo que agregar', '2008-02-06 15:16:02', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (126, 1, 'y hacer la listita tipo msn', '2008-02-06 15:16:11', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (127, 4, 'y ponerles privados????', '2008-02-06 15:16:38', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (128, 3, 'y si... el msn es el paradigma', '2008-02-06 15:16:42', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (129, 1, 'tambien', '2008-02-06 15:16:46', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (130, 4, 'sip por lo visto jeje', '2008-02-06 15:17:12', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (131, 4, 'creo que no entraba a un chat desde por lo menos 4 a?os', '2008-02-06 15:17:38', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (132, 4, 'seguira existiendo el latinchat', '2008-02-06 15:17:56', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (133, 4, '??', '2008-02-06 15:18:00', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (134, 4, '', '2008-02-06 15:18:01', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (135, 4, '', '2008-02-06 15:18:03', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (136, 1, 'yo creo que si', '2008-02-06 15:18:21', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (137, 4, 'q asco lo compro starmedia', '2008-02-06 15:19:20', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (138, 4, 'y ahora bochas de anuncios', '2008-02-06 15:19:36', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (139, 4, 'de esos molestos', '2008-02-06 15:19:44', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (140, 3, 'el mundo es una bocha de anuncios', '2008-02-06 15:19:53', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (141, 1, 'y si,', '2008-02-06 15:20:05', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (142, 1, 'encima Mocosoft compra Yahoo', '2008-02-06 15:20:11', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (143, 1, '&ntilde;&ntilde;&ntilde;', '2008-02-06 15:22:04', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (144, 4, 'hmmm eso esta verde todavia ', '2008-02-06 15:22:55', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (145, 4, 'pero el amigo bill ', '2008-02-06 15:23:02', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (146, 4, 'no es ningun boludo', '2008-02-06 15:23:10', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (147, 1, 'y no', '2008-02-06 15:23:29', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (148, 1, 'je, alguien no cerro un &lt;b&gt;', '2008-02-06 15:23:59', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (149, 1, 'un b', '2008-02-06 15:24:02', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (150, 1, '&lt;/b&gt;', '2008-02-06 15:24:30', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (151, 1, 'asda', '2008-02-06 15:24:32', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (152, 1, '&lt;/b&gt;&lt;/b&gt;&lt;/b&gt;&lt;/b&gt;&lt;/b&gt;', '2008-02-06 15:24:37', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (153, 1, 'asdad', '2008-02-06 15:24:40', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (154, 1, 'ahi esta', '2008-02-06 15:24:46', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (155, 1, 'je', '2008-02-06 15:24:47', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (156, 1, 'el amigo bill no sobresale en programacion pero si en negocios', '2008-02-06 15:25:35', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (157, 4, '&lt;b&gt;Todo puede ser &lt;b/&gt;', '2008-02-06 15:25:50', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (158, 1, '&lt;h1&gt;Esto es un h1&lt;/h1&gt;', '2008-02-06 15:25:55', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (159, 1, 'asd', '2008-02-06 15:26:13', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (160, 1, 'voy a cerrar el b &lt;/b&gt;&lt;/b&gt;', '2008-02-06 15:26:21', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (161, 1, 'ahora si', '2008-02-06 15:26:26', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (162, 4, 'un groso en negocios', '2008-02-06 15:26:42', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (163, 1, 'el garca supermo quizas?', '2008-02-06 15:28:06', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (164, 4, 'habria q comprobar q por lo menos haya escrito un caracter', '2008-02-06 15:28:31', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (165, 4, 'sino puedo mandar espacios blancos', '2008-02-06 15:28:43', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (166, 4, '', '2008-02-06 15:28:45', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (167, 4, '', '2008-02-06 15:28:46', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (168, 4, '', '2008-02-06 15:28:48', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (169, 4, '', '2008-02-06 15:28:48', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (170, 4, 'como los q mande', '2008-02-06 15:28:57', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (171, 4, 'je', '2008-02-06 15:29:03', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (172, 1, 'si', '2008-02-06 15:29:17', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (173, 1, 'banca', '2008-02-06 15:29:20', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (174, 1, 'listo', '2008-02-06 15:31:59', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (175, 1, '', '2008-02-06 15:32:00', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (176, 1, '', '2008-02-06 15:32:01', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (177, 1, '', '2008-02-06 15:32:02', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (178, 1, '(f5)', '2008-02-06 15:32:09', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (179, 1, 'hola', '2008-02-06 16:26:54', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (180, 4, 'sigue este chat abierto', '2008-02-06 16:39:39', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (181, 4, '', '2008-02-06 16:39:42', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (182, 4, '????', '2008-02-06 16:40:02', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (183, 6, 'lllllll', '2008-02-06 18:44:41', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (184, 6, 'mmm', '2008-02-06 18:45:39', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (185, 9, 'sarasa', '2008-02-07 11:58:59', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (186, 10, 'hola', '2008-02-07 12:56:55', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (187, 11, 'hla', '2008-02-07 12:57:17', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (188, 11, 'rrt', '2008-02-07 13:26:19', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (189, 10, 'bnbn', '2008-02-07 13:26:25', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (190, 10, 'asd', '2008-02-07 17:49:28', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (191, 10, 'sddddddddd', '2008-02-07 17:53:53', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (192, 12, 'hola desde lo del chino', '2008-02-08 00:32:59', 'Y', '190.17.34.180');
INSERT INTO `gc_post` VALUES (193, 12, 'kdsad', '2008-02-08 00:37:28', 'Y', '190.17.34.180');
INSERT INTO `gc_post` VALUES (194, 13, 'hola', '2008-02-13 13:56:55', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (195, 13, 'asdas', '2008-02-13 14:17:55', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (196, 13, 'lkjhlkj', '2008-02-13 14:19:45', 'Y', '201.231.186.22');
INSERT INTO `gc_post` VALUES (197, 15, 'viol,l&ntilde;yt&ntilde;ykgfgvcfnvkdkvlkhlgklglglgkg', '2008-02-23 16:43:48', 'Y', '190.17.20.19');
INSERT INTO `gc_post` VALUES (198, 15, 'hhgjtyhyfgjgtjgkuyyjy6rtrrrrrrrrcdvhvgfghghggbjk', '2008-02-23 16:44:04', 'Y', '190.17.20.19');
INSERT INTO `gc_post` VALUES (199, 17, 'hello', '2008-03-14 11:57:58', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (200, 18, 'hola', '2008-03-14 12:02:11', 'Y', '190.48.247.234');
INSERT INTO `gc_post` VALUES (201, 18, 'asdfasd', '2008-03-14 12:02:14', 'Y', '190.48.247.234');
INSERT INTO `gc_post` VALUES (202, 17, 'hola', '2008-03-14 12:02:21', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (203, 17, 'con este sistema', '2008-03-14 12:02:24', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (204, 17, 'voya  aponer los comentarios', '2008-03-14 12:02:28', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (205, 17, 'en linco', '2008-03-14 12:02:29', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (206, 18, 'jejej', '2008-03-14 12:02:32', 'Y', '190.48.247.234');
INSERT INTO `gc_post` VALUES (207, 17, 'no tenes que refrescar la pagina', '2008-03-14 12:02:35', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (208, 18, 'buenisimo !!!', '2008-03-14 12:02:41', 'Y', '190.48.247.234');
INSERT INTO `gc_post` VALUES (209, 17, 'y si', '2008-03-14 12:02:42', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (210, 17, 'uh', '2008-03-14 12:03:03', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (211, 19, 'hola', '2008-03-27 10:18:05', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (212, 21, 'fdfd', '2008-03-27 10:19:51', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (213, 19, 'asdas', '2008-03-27 10:20:03', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (214, 21, 'que pasa?', '2008-03-27 10:21:52', 'Y', '190.3.16.235');
INSERT INTO `gc_post` VALUES (215, 22, 'alo', '2008-03-29 00:11:08', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (216, 22, 'tudo beim?', '2008-03-29 00:11:31', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (217, 22, 'hola', '2008-03-29 00:11:40', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (218, 23, 'kkk', '2008-03-29 00:18:45', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (219, 24, 'asdf', '2008-03-29 00:18:53', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (220, 24, 'buenas', '2008-03-29 00:18:59', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (221, 23, 'ahora si', '2008-03-29 00:19:03', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (222, 23, 'que acelgas', '2008-03-29 00:19:08', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (223, 24, 'esta muy bueno esto', '2008-03-29 00:19:09', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (224, 24, 'javascript?', '2008-03-29 00:19:19', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (225, 23, 'no se nota el refresh', '2008-03-29 00:19:23', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (226, 23, 'ajax', '2008-03-29 00:19:28', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (227, 23, 'si', '2008-03-29 00:19:30', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (228, 23, 'php   javascript = ajax', '2008-03-29 00:19:39', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (229, 24, 'cuando hace refresh? cuando envias un mensaje?', '2008-03-29 00:19:46', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (230, 23, 'si, y periodicamente cada 3 segs', '2008-03-29 00:19:59', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (231, 23, 'lo que pasa', '2008-03-29 00:20:08', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (232, 23, 'es que aveces tarda', '2008-03-29 00:20:11', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (233, 23, 'porque el servidor es una', '2008-03-29 00:20:17', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (234, 23, 'garcha', '2008-03-29 00:20:18', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (235, 24, 'es un php modificado? o es php   javascript', '2008-03-29 00:20:25', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (236, 23, 'es un reloj en javascript que hace un refresh del div', '2008-03-29 00:20:48', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (237, 23, 'le quiero pones esto acada nota', '2008-03-29 00:21:06', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (238, 24, 'ah', '2008-03-29 00:21:07', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (239, 23, 'asi ponen comentarios', '2008-03-29 00:21:11', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (240, 24, 'esta muy bueno.... es un chat de noticias', '2008-03-29 00:21:41', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (241, 24, 'los canales son las mismas noticias', '2008-03-29 00:21:54', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (242, 23, 'si, en realidad no diria chat, va a decir comentarios', '2008-03-29 00:22:07', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (243, 24, 'el problema es que cuando hace refresh vuelve arriba....', '2008-03-29 00:22:21', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (244, 23, 'la diferencia con lso tradicionales es que no tenes que darle f5 pra ver los nuevos', '2008-03-29 00:22:32', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (245, 24, 'tendrias que hacer... que el ultimo mensaje se apile arriba', '2008-03-29 00:22:33', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (246, 23, 'te anda el scroll? a mi no', '2008-03-29 00:22:41', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (247, 24, 'el scroll me anda... pero tengo el problema que te escribi', '2008-03-29 00:23:10', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (248, 23, 'si, lo voy a hacer ahora mismo', '2008-03-29 00:23:15', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (249, 23, 'no te vayas', '2008-03-29 00:23:20', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (250, 24, 'ok', '2008-03-29 00:23:34', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (251, 23, 'ahora?', '2008-03-29 00:24:00', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (252, 24, '?', '2008-03-29 00:24:00', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (253, 23, 'y la barrita arriba no?', '2008-03-29 00:24:09', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (254, 24, 'perfecto', '2008-03-29 00:24:14', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (255, 24, 'ahora si', '2008-03-29 00:24:20', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (256, 24, 'estoy me hace acordar a el viejo programa de chat que hice.... lo hab&igrave;a hecho funcionar en internet.. y asi chateaba con maru', '2008-03-29 00:24:42', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (257, 23, 'quiero hacer algo que funcione', '2008-03-29 00:24:47', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (258, 23, 'que lo use mucho la gente', '2008-03-29 00:24:53', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (259, 23, 'que lo cague a palos', '2008-03-29 00:24:56', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (260, 23, 'ahora no chateas mas', '2008-03-29 00:25:24', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (261, 23, 'ahora choteas', '2008-03-29 00:25:27', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (262, 23, 'como va todo por alli?', '2008-03-29 00:25:44', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (263, 24, 'todo bien... luchando con deudas y cuentas... comotodos', '2008-03-29 00:26:02', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (264, 23, 'me parece una chica muy copada tu novia', '2008-03-29 00:26:19', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (265, 24, 'pero bien... ma&ntilde;ana vamos a ver un juego de sillones', '2008-03-29 00:26:22', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (266, 23, 'muy alegre', '2008-03-29 00:26:24', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (267, 23, 'ah que bueeno', '2008-03-29 00:26:35', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (268, 24, 'si... es muy alegre... todavia no la conozco de mal humor', '2008-03-29 00:26:43', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (269, 23, 'eso es muy bueno!!', '2008-03-29 00:26:53', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (270, 23, 'hay que reir', '2008-03-29 00:27:12', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (271, 24, 'si tal cual.... siempre tira hacia arriba', '2008-03-29 00:27:12', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (272, 24, 'bueno.. me voy a dormir martin.. nos vemos ma&ntilde;ana?', '2008-03-29 00:27:58', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (273, 23, 'toda esta conversacion se guarda en la base, te imaginas si funciona lo de los comentarios la de datos que podemos acumular?', '2008-03-29 00:28:25', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (274, 23, 'bueno dale', '2008-03-29 00:28:30', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (275, 24, 'mysql?', '2008-03-29 00:28:47', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (276, 23, 'si', '2008-03-29 00:28:54', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (277, 24, 'muy groso... cuando hace un refresh lo saca de la base?', '2008-03-29 00:29:10', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (278, 23, 'si, todo', '2008-03-29 00:29:24', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (279, 23, 'es muy simple todo', '2008-03-29 00:29:44', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (280, 23, 'te lo paso por mail', '2008-03-29 00:29:48', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (281, 24, 'seria escribir-&gt;mysql-&gt;ajax-&gt;pantalla?', '2008-03-29 00:29:53', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (282, 23, 'y el sitio de noticias tambien', '2008-03-29 00:29:56', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (283, 23, 'no, no tiene objetos', '2008-03-29 00:30:07', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (284, 24, 'dale', '2008-03-29 00:30:07', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (285, 23, 'ahora te envio todo', '2008-03-29 00:30:18', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (286, 24, 'dale... gracias', '2008-03-29 00:30:30', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (287, 24, 'bueno nos vemos ma&ntilde;ana martin... que descanses y felicitaciones', '2008-03-29 00:30:47', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (288, 24, ':)', '2008-03-29 00:30:57', 'Y', '200.117.152.150');
INSERT INTO `gc_post` VALUES (289, 23, 'gracias', '2008-03-29 00:31:02', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (290, 23, ':))', '2008-03-29 00:31:08', 'Y', '201.231.184.33');
INSERT INTO `gc_post` VALUES (291, 23, 'que descanses y ma&ntilde;ana tenes du guita, gracias a vos', '2008-03-29 00:31:19', 'Y', '201.231.184.33');

-- --------------------------------------------------------

-- 
-- Estructura de tabla para la tabla `gc_user`
-- 

CREATE TABLE IF NOT EXISTS `gc_user` (
  `id` int(11) NOT NULL auto_increment,
  `nick` varchar(50) NOT NULL default '',
  `firstname` varchar(255) NOT NULL default '',
  `surname` varchar(255) NOT NULL default '',
  `age` int(2) NOT NULL default '0',
  `joined` datetime NOT NULL default '0000-00-00 00:00:00',
  `ip` varchar(20) NOT NULL default '',
  `online` tinyint(1) NOT NULL default '1',
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 AUTO_INCREMENT=25 ;

-- 
-- Volcar la base de datos para la tabla `gc_user`
-- 

INSERT INTO `gc_user` VALUES (1, 'pepe', '', '', 0, '2008-02-06 14:14:17', '', 0);
INSERT INTO `gc_user` VALUES (2, 'mike', '', '', 0, '2008-02-06 14:17:42', '', 0);
INSERT INTO `gc_user` VALUES (3, 'G-Fra!', '', '', 0, '2008-02-06 14:46:31', '', 0);
INSERT INTO `gc_user` VALUES (4, 'Guille', '', '', 0, '2008-02-06 15:09:29', '', 0);
INSERT INTO `gc_user` VALUES (5, 'e', '', '', 0, '2008-02-06 15:13:27', '', 0);
INSERT INTO `gc_user` VALUES (6, 'pepe', '', '', 0, '2008-02-06 17:58:21', '', 0);
INSERT INTO `gc_user` VALUES (7, 'juan', '', '', 0, '2008-02-06 18:34:43', '', 0);
INSERT INTO `gc_user` VALUES (8, 'coco', '', '', 0, '2008-02-07 02:27:53', '', 0);
INSERT INTO `gc_user` VALUES (9, 'nick', '', '', 0, '2008-02-07 11:58:52', '', 0);
INSERT INTO `gc_user` VALUES (10, 'pep', '', '', 0, '2008-02-07 12:56:49', '', 0);
INSERT INTO `gc_user` VALUES (11, 'coco', '', '', 0, '2008-02-07 12:57:13', '', 0);
INSERT INTO `gc_user` VALUES (12, 'coco', '', '', 0, '2008-02-08 00:32:39', '', 1);
INSERT INTO `gc_user` VALUES (13, 'pepe', '', '', 0, '2008-02-13 13:56:49', '', 1);
INSERT INTO `gc_user` VALUES (14, 'caca', '', '', 0, '2008-02-13 13:57:59', '', 1);
INSERT INTO `gc_user` VALUES (15, 'caca', '', '', 0, '2008-02-23 16:42:49', '', 1);
INSERT INTO `gc_user` VALUES (16, 'caca', '', '', 0, '2008-03-11 20:22:57', '', 1);
INSERT INTO `gc_user` VALUES (17, 'pepe-lotas', '', '', 0, '2008-03-14 11:57:53', '', 1);
INSERT INTO `gc_user` VALUES (18, 'pepe', '', '', 0, '2008-03-14 12:01:59', '', 1);
INSERT INTO `gc_user` VALUES (19, 'pepe', '', '', 0, '2008-03-27 10:17:53', '', 1);
INSERT INTO `gc_user` VALUES (20, 'coco', '', '', 0, '2008-03-27 10:19:22', '', 1);
INSERT INTO `gc_user` VALUES (21, 'goles', '', '', 0, '2008-03-27 10:19:44', '', 1);
INSERT INTO `gc_user` VALUES (22, 'martin', '', '', 0, '2008-03-29 00:10:56', '', 1);
INSERT INTO `gc_user` VALUES (23, 'copoo', '', '', 0, '2008-03-29 00:14:59', '', 1);
INSERT INTO `gc_user` VALUES (24, 'afasd', '', '', 0, '2008-03-29 00:18:47', '', 1);

--liquibase formatted sql

--changeset ferrefix:catalogo-001 logicalFilePath:db/changelog/001-schema.sql
CREATE TABLE productos (
    id_producto VARCHAR(36) PRIMARY KEY,
    version BIGINT NOT NULL DEFAULT 0,
    nombre VARCHAR(160) NOT NULL,
    marca VARCHAR(100) NOT NULL,
    categoria VARCHAR(80) NOT NULL,
    precio_venta DECIMAL(12,0) NOT NULL,
    stock INT NOT NULL,
    descripcion VARCHAR(4000) NOT NULL,
    imagen VARCHAR(255) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_creacion DATETIME(6) NOT NULL,
    CONSTRAINT ck_producto_stock CHECK (stock >= 0),
    CONSTRAINT ck_producto_precio CHECK (precio_venta >= 0)
);
CREATE INDEX idx_productos_activo ON productos(activo);
CREATE TABLE producto_especificaciones (
    producto_id VARCHAR(36) NOT NULL,
    clave VARCHAR(120) NOT NULL,
    valor VARCHAR(500) NOT NULL,
    PRIMARY KEY (producto_id, clave),
    CONSTRAINT fk_especificaciones_producto FOREIGN KEY (producto_id) REFERENCES productos(id_producto)
);

--changeset ferrefix:catalogo-002 logicalFilePath:db/changelog/002-productos-iniciales.sql
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223214',0,'Taladro Percutor Inalámbrico 20V Max XR','DeWalt','Herramientas',129990,12,'Taladro percutor inalámbrico compacto con motor sin carbones (Brushless) de alto rendimiento. Ofrece mayor autonomía y durabilidad para perforaciones exigentes en concreto, madera y metal. Cuenta con luz LED integrada con temporizador para iluminar el área de trabajo en espacios reducidos.','/media/productos/taladro-percutor.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223214','Potencia / Voltaje','20V MAX');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223214','Tipo de Motor','Brushless (Sin escobillas)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223214','Velocidad variable','0 - 550 / 0 - 2,000 RPM');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223214','Impactos por minuto','0 - 34,000 GPM');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223214','Mandril','1/2 pulgada (13 mm) metálico autoajustable');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223214','Peso','1.6 kg');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223214','Garantía','3 años oficial de la marca');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223214','Incluye','2 Baterías 20V 2.0Ah, cargador rápido y maletín rígido');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223215',0,'Sierra Circular 7-1/4" 1800W con Guía Láser','Makita','Herramientas',149990,8,'Sierra circular potente diseñada para cortes longitudinales y transversales precisos en madera maciza y derivados. Equipada con base de aluminio resistente, soplador de polvo integrado y empuñadura ergonómica antideslizante para mayor control y seguridad.','/media/productos/sierra-circular.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223215','Potencia','1800 Watts');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223215','Diámetro del disco','7-1/4" (185 mm)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223215','Velocidad sin carga','5,800 RPM');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223215','Profundidad de corte a 90°','64 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223215','Profundidad de corte a 45°','43 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223215','Peso','4.2 kg');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223215','Garantía','1 año oficial Makita');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223215','Incluye','Disco de carburo de 24 dientes, guía paralela y llave');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223216',0,'Esmeril Angular 4-1/2" 850W Heavy Duty','Bosch','Herramientas',54990,25,'Esmeril angular profesional diseñado para corte, desbaste y lijado en metales y mampostería. Su carcasa compacta permite un agarre cómodo con una sola mano, mientras que sus rejillas de ventilación optimizadas extienden la vida útil del motor.','/media/productos/esmeril-angular.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223216','Potencia','850 Watts');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223216','Diámetro del disco','4-1/2" (115 mm)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223216','Velocidad','11,000 RPM');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223216','Eje','M14 estándar');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223216','Peso','1.9 kg');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223216','Garantía','2 años oficial Bosch');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223216','Incluye','Empuñadura auxiliar, guarda de protección y llave de brida');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223217',0,'Cemento Especial Bío Bío Saco 25 kg','Bío Bío','Construcción',4890,140,'Cemento de uso general de fraguado controlado y alta resistencia mecánica inicial y final. Formulado para la confección de hormigones estructurales, morteros de pega, estucos y radieres residenciales e industriales.','/media/productos/cemento-biobio.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223217','Presentación','Saco de 25 kg');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223217','Tipo','Cemento hidráulico alta resistencia');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223217','Norma','NCh148 Of.68');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223217','Rendimiento estimado','Aprox. 0.02 m³ de mortero por saco');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223217','Uso recomendado','Cimientos, sobrecimientos, losas y albañilería');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223217','Almacenamiento','Lugar seco y bajo techo sobre tarima');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223218',0,'Set de Brocas y Puntas Mixtas 100 Piezas en Estuche','Bosch','Fijaciones',29990,18,'Set integral para taladrado y atornillado compatible con todas las marcas de taladros del mercado. Incluye brocas para madera, metal (HSS-TiN) y concreto, además de una amplia variedad de puntas Phillips, Pozidriv, Torx y hexagonales con adaptador magnético.','/media/productos/set-brocas.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223218','Cantidad de piezas','100 unidades');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223218','Material brocas metal','Acero rápido con recubrimiento de titanio');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223218','Brocas para concreto','Punta de carburo de tungsteno (3 a 8 mm)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223218','Brocas para madera','Puntas centradoras helicoidales (3 a 10 mm)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223218','Estuche','Maletín modular de plástico de alto impacto');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223218','Garantía','6 meses');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223219',0,'Generador Eléctrico a Gasolina 3000W 7HP Monofásico','KRAFTER','Electricidad',289990,5,'Generador a combustión ideal para respaldo eléctrico en hogares, parcelas o faenas de construcción donde no hay suministro de red. Posee regulador automático de voltaje (AVR) que protege artefactos sensibles contra fluctuaciones eléctricas.','/media/productos/generador-electrico.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223219','Potencia Nominal','2800 Watts');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223219','Potencia Máxima','3000 Watts');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223219','Motor','4 tiempos 7.0 HP OHV monocilíndrico');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223219','Capacidad estanque','15 Litros');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223219','Autonomía','Aprox. 9 horas a media carga');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223219','Voltaje / Frecuencia','220V / 50 Hz');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223219','Sistema de partida','Manual retráctil');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223219','Garantía','1 año');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223220',0,'Set Llave Monomando Lavaplatos Cuello Flexible Negro Mate','Stretto','Gasfitería',42990,15,'Grifería monomando moderna con caño de silicona flexible de 360 grados y terminación negro mate de alta resistencia a la corrosión. Incorpora cartucho cerámico antifuga de 35 mm y aireador que reduce hasta un 40% el consumo de agua.','/media/productos/llave-monomando.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223220','Material','Cuerpo de latón macizo y cuello flexible de silicona');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223220','Acabado','Negro Mate electrostático');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223220','Tipo de cierre','Cartucho cerámico 35 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223220','Conexión','Flexibles de acero inoxidable G 1/2"');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223220','Presión de trabajo','1 a 5 bar');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223220','Garantía','5 años');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223221',0,'Esmalte al Agua Profesional Blanco Semibrillo 1 Galón','Ceresita','Pinturas',31990,32,'Pintura esmalte al agua de formulación premium con tecnología antihongos y antibacterias. Posee excelente lavabilidad, secado rápido y bajo olor, ideal para aplicación en muros interiores y exteriores de baños, cocinas, piezas y fachadas.','/media/productos/esmalte-ceresita.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223221','Formato','1 Galón (3.785 Litros)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223221','Terminación','Semibrillo');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223221','Rendimiento','40 a 45 m² por mano por galón');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223221','Tiempo de secado al tacto','30 a 60 minutos');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223221','Repintado','4 a 6 horas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223221','Base','Acuosa (Lavable con agua)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223221','Uso','Interior y exterior');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223222',0,'Arnés de Seguridad 4 Argollas Anticaídas con Cabo de Vida','Steelpro','Seguridad',45990,20,'Arnés de cuerpo entero diseñado para detención de caídas y posicionamiento en trabajos en altura. Fabricado en cintas de poliéster de alta tenacidad con costuras reforzadas, hebillas de conexión rápida y almohadilla lumbar transpirable para mayor confort.','/media/productos/arnes-seguridad.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223222','Argollas','1 dorsal anticaídas, 2 laterales de posicionamiento, 1 esternal');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223222','Cinta','Poliéster 45 mm resistencia a la tracción > 25 kN');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223222','Cabo de vida','Incluido con absorbedor de impacto y mosquetones doble seguro');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223222','Certificación','Norma Chilena NCh 1258 y certificación CESMEC');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223222','Capacidad máxima','140 kg (usuario + herramientas)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223222','Garantía','1 año contra defectos de fabricación');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223223',0,'Pack 1000 Tornillos Autoperforantes Drywall 6x1-1/4"','Mamut','Fijaciones',11990,55,'Tornillos fosfatizados negros con punta broca diseñados para la fijación de planchas de yeso cartón (Volcanita/Gyplac) a perfiles metálicos estructurales (Metalcon) de hasta 0.85 mm de espesor sin necesidad de guía previa.','/media/productos/tornillos-drywall.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223223','Medida','6 x 1-1/4" (Aprox. 32 mm longitud)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223223','Cabeza','Trompeta ranura Phillips N°2');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223223','Punta','Broca autoperforante');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223223','Recubrimiento','Fosfatizado negro anticorrosivo');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223223','Presentación','Caja de 1000 unidades');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223223','Uso recomendado','Tabiquería, cielos falsos y perfiles Metalcon');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223224',0,'Cubierta Melamina Café 15mm 60x120cm','Masisa','Maderas',9990,45,'Cubierta de melamina tono café de 15 mm y 60x120 cm, diseñada para la construcción de muebles, cubiertas de closet, escritorios y superficies de trabajo. Su laminado melamínico resiste la humedad, los rayados y la limpieza diaria, entregando una terminación uniforme sin necesidad de barniz.','/media/productos/cubierta-melamina.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223224','Espesor','15 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223224','Medidas','60 x 120 cm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223224','Color','Café');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223224','Terminación','Melamina');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223224','Cara','Doble cara melamínica');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223224','Uso recomendado','Mueblería, closet y superficies de trabajo');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223224','Presentación','1 cubierta');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223225',0,'Tablero OSB Multiplac 8mm 122x244cm','Multiplac','Maderas',10990,60,'Tablero OSB de 8 mm y 122x244 cm, fabricado con virutas de madera encoladas y prensadas en capas cruzadas. Ideal para revestimiento de muros, tabiques, cielos y bases de mobiliario, con buena resistencia mecánica y estabilidad dimensional.','/media/productos/osb-multiplac.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223225','Espesor','8 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223225','Medidas','122 x 244 cm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223225','Tipo','OSB (Oriented Strand Board)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223225','Superficie','Aspecto natural de viruta');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223225','Certificación','Baja emisión de formaldehído (E1)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223225','Uso recomendado','Construcción, revestimiento y mobiliario');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223225','Presentación','1 tablero');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223226',0,'Terciado Ranurado 9mm 122x244cm','Multiplac','Maderas',10990,38,'Terciado ranurado de 9 mm con listones verticales que imitan madera machihembrada. Su cara ranurada entrega un acabado decorativo inmediato, ideal para revestir muros, cielos, tabiques y fondos de muebles en interiores.','/media/productos/terciado-ranurado.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223226','Espesor','9 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223226','Medidas','122 x 244 cm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223226','Tipo','Terciado ranurado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223226','Ranurado','Vertical decorativo tipo machihembrado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223226','Terminación','Natural, lista para barnizar o pintar');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223226','Uso recomendado','Revestimientos decorativos e interiores');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223226','Presentación','1 tablero');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223227',0,'Terciado Estructural 9mm 122x244cm','Multiplac','Maderas',15290,30,'Terciado estructural de 9 mm y 122x244 cm, conformado por chapas de madera encoladas en capas cruzadas que le entregan alta resistencia mecánica y estabilidad dimensional. Diseñado para soportar cargas y reforzar estructuras de madera en construcción y habilitación de espacios.','/media/productos/terciado-estructural.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223227','Espesor','9 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223227','Medidas','122 x 244 cm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223227','Tipo','Terciado estructural (plywood)');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223227','Resistencia','Alta resistencia a cargas mecánicas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223227','Encolado','Cola estructural resistente a la humedad');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223227','Uso recomendado','Estructuras, refuerzos y habilitación de espacios');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223227','Presentación','1 tablero');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223228',0,'Guantes de Nitrilo Alta Destreza','Steelpro','Seguridad',2090,80,'Guante de alta destreza para trabajos de precisión. Fabricado en poliéster 13 gauge con palma recubierta de espuma de nitrilo, entrega buen agarre en superficies mojadas y resistencia a hidrocarburos.','/media/productos/guantes-nitrilo.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223228','Material','Poliéster 13 gauge');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223228','Recubrimiento','Espuma de nitrilo en la palma');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223228','Agarre','Alto desempeño en seco y mojado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223228','Resistencia','Aceites e hidrocarburos');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223228','Uso recomendado','Trabajos de precisión, manipulación y mantenimiento');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223228','Presentación','1 par');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223229',0,'Lentes de Protección Envolventes ANSI Z87.1','Steelpro','Seguridad',2880,70,'Lentes envolventes con protección lateral y lente resistente a impactos. Cumplen la norma ANSI Z87.1, ideales para obras y trabajos que exigen certificación de seguridad ocular.','/media/productos/lentes-proteccion.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223229','Tipo','Envolvente con protección lateral');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223229','Lente','Policarbonato resistente a impactos');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223229','Certificación','ANSI Z87.1');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223229','Uso recomendado','Construcción, taller e industria');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223229','Presentación','1 unidad');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223230',0,'Chaleco Reflectante Alta Visibilidad','Steelpro','Seguridad',19990,50,'Chaleco de alta visibilidad con franjas reflectantes, esencial para la seguridad en obras de construcción y trabajos nocturnos. Confeccionado en malla liviana y transpirable.','/media/productos/chaleco-reflectante.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223230','Color','Amarillo');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223230','Material','Malla de poliéster');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223230','Franjas','Reflectantes de alta visibilidad');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223230','Tallas','M / L / XL');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223230','Uso recomendado','Obras, tránsito y trabajos nocturnos');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223230','Presentación','1 unidad');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,descripcion,imagen,activo,fecha_creacion) VALUES ('5422223231',0,'Casco de Construcción Estándar EN397','Steelpro','Seguridad',4761,65,'Casco de polietileno de alta densidad con arnés interior ajustable de 6 puntos, banda de sudor y ranuras universales para acoplar orejeras o viseras. Cumple norma EN397 / ANSI Z89.1.','/media/productos/casco-construccion.webp',true,'2026-11-11 00:00:00');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223231','Material','Polietileno de alta densidad');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223231','Arnés','Ajustable de 6 puntos');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223231','Norma','EN397 / ANSI Z89.1');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223231','Ranuras','Universales para orejeras o viseras');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223231','Color','Amarillo');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('5422223231','Presentación','1 unidad');

--changeset ferrefix:catalogo-003 logicalFilePath:db/changelog/003-descripciones-producto.sql
--validCheckSum: 9:7cc7ad0ed80f1e261c5e528286bee906
-- CHANGE conserva la definicion original y funciona tambien en MariaDB 10.4 de XAMPP.
ALTER TABLE productos
    CHANGE COLUMN descripcion descripcion_larga VARCHAR(4000) NOT NULL,
    ADD COLUMN descripcion_corta VARCHAR(300) NOT NULL DEFAULT '';

--changeset ferrefix:catalogo-004 logicalFilePath:db/changelog/004-presentacion-producto.sql
ALTER TABLE productos
    ADD COLUMN unidad_venta VARCHAR(20) NOT NULL DEFAULT 'unidad',
    ADD COLUMN contenido_presentacion VARCHAR(120) NOT NULL DEFAULT '1 unidad',
    ADD CONSTRAINT ck_producto_unidad_venta CHECK (unidad_venta IN ('unidad','caja','bolsa','kilo','pack','saco','rollo','metro','litro'));

--changeset ferrefix:catalogo-004-tornillos logicalFilePath:db/changelog/004-presentacion-producto.sql
--validCheckSum: 9:9dd7d164159dd2ad661ee586a72276b5
UPDATE productos SET unidad_venta = 'pack', contenido_presentacion = '1000 unidades', version = version + 1
WHERE id_producto = '5422223223' AND nombre = 'Pack 1000 Tornillos Autoperforantes Drywall 6x1-1/4"';

--changeset ferrefix:catalogo-005 logicalFilePath:db/changelog/005-catalogo-100.sql
--validCheckSum: 9:3d6df9131add992506463bd9e3d03b65
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000001',0,'Tornillo para madera 3 × 16 mm','Genérica','Fijaciones',2370,25,'caja','100 unidades','Caja de 100 tornillos para madera de 3 × 16 mm.','Tornillo de acero zincado con cabeza avellanada y ranura Phillips. Presentación de 100 unidades para trabajos de carpintería. Selecciona la longitud según el espesor de las piezas y realiza una perforación guía cuando corresponda. El precio y el stock se expresan por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000001','Diámetro','3 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000001','Largo','16 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000001','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000001','Cabeza','Avellanada');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000001','Ranura','Phillips');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000001','Uso','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000002',0,'Tornillo para madera 3 × 20 mm','Genérica','Fijaciones',2490,25,'caja','100 unidades','Caja de 100 tornillos para madera de 3 × 20 mm.','Tornillo de acero zincado con cabeza avellanada y ranura Phillips. Presentación de 100 unidades para trabajos de carpintería. Selecciona la longitud según el espesor de las piezas y realiza una perforación guía cuando corresponda. El precio y el stock se expresan por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000002','Diámetro','3 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000002','Largo','20 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000002','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000002','Cabeza','Avellanada');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000002','Ranura','Phillips');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000002','Uso','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000003',0,'Tornillo para madera 3.5 × 25 mm','Genérica','Fijaciones',2640,25,'caja','100 unidades','Caja de 100 tornillos para madera de 3.5 × 25 mm.','Tornillo de acero zincado con cabeza avellanada y ranura Phillips. Presentación de 100 unidades para trabajos de carpintería. Selecciona la longitud según el espesor de las piezas y realiza una perforación guía cuando corresponda. El precio y el stock se expresan por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000003','Diámetro','3.5 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000003','Largo','25 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000003','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000003','Cabeza','Avellanada');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000003','Ranura','Phillips');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000003','Uso','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000004',0,'Tornillo para madera 4 × 30 mm','Genérica','Fijaciones',2790,25,'caja','100 unidades','Caja de 100 tornillos para madera de 4 × 30 mm.','Tornillo de acero zincado con cabeza avellanada y ranura Phillips. Presentación de 100 unidades para trabajos de carpintería. Selecciona la longitud según el espesor de las piezas y realiza una perforación guía cuando corresponda. El precio y el stock se expresan por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000004','Diámetro','4 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000004','Largo','30 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000004','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000004','Cabeza','Avellanada');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000004','Ranura','Phillips');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000004','Uso','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000005',0,'Tornillo para madera 4 × 40 mm','Genérica','Fijaciones',3090,25,'caja','100 unidades','Caja de 100 tornillos para madera de 4 × 40 mm.','Tornillo de acero zincado con cabeza avellanada y ranura Phillips. Presentación de 100 unidades para trabajos de carpintería. Selecciona la longitud según el espesor de las piezas y realiza una perforación guía cuando corresponda. El precio y el stock se expresan por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000005','Diámetro','4 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000005','Largo','40 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000005','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000005','Cabeza','Avellanada');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000005','Ranura','Phillips');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000005','Uso','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000006',0,'Tornillo para madera 4 × 50 mm','Genérica','Fijaciones',3390,25,'caja','100 unidades','Caja de 100 tornillos para madera de 4 × 50 mm.','Tornillo de acero zincado con cabeza avellanada y ranura Phillips. Presentación de 100 unidades para trabajos de carpintería. Selecciona la longitud según el espesor de las piezas y realiza una perforación guía cuando corresponda. El precio y el stock se expresan por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000006','Diámetro','4 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000006','Largo','50 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000006','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000006','Cabeza','Avellanada');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000006','Ranura','Phillips');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000006','Uso','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000007',0,'Tornillo para madera 5 × 60 mm','Genérica','Fijaciones',3690,25,'caja','100 unidades','Caja de 100 tornillos para madera de 5 × 60 mm.','Tornillo de acero zincado con cabeza avellanada y ranura Phillips. Presentación de 100 unidades para trabajos de carpintería. Selecciona la longitud según el espesor de las piezas y realiza una perforación guía cuando corresponda. El precio y el stock se expresan por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000007','Diámetro','5 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000007','Largo','60 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000007','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000007','Cabeza','Avellanada');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000007','Ranura','Phillips');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000007','Uso','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000008',0,'Tornillo para madera 6 × 80 mm','Genérica','Fijaciones',4290,25,'caja','100 unidades','Caja de 100 tornillos para madera de 6 × 80 mm.','Tornillo de acero zincado con cabeza avellanada y ranura Phillips. Presentación de 100 unidades para trabajos de carpintería. Selecciona la longitud según el espesor de las piezas y realiza una perforación guía cuando corresponda. El precio y el stock se expresan por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000008','Diámetro','6 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000008','Largo','80 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000008','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000008','Cabeza','Avellanada');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000008','Ranura','Phillips');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000008','Uso','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000009',0,'Tornillo drywall punta fina #6 × 1"','Genérica','Fijaciones',3290,40,'caja','100 unidades','100 tornillos drywall #6 × 1" de punta fina.','Tornillo fosfatizado de cabeza trompeta y ranura Phillips para fijación de placas de yeso cartón en soportes compatibles. Verifica el tipo y espesor del soporte antes de instalar. La presentación contiene 100 unidades y se vende por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000009','Calibre','#6');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000009','Largo','1 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000009','Terminación','Fosfatizado negro');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000009','Cabeza','Trompeta');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000009','Punta','Fina');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000010',0,'Tornillo drywall punta fina #6 × 1-1/4"','Genérica','Fijaciones',3390,40,'caja','100 unidades','100 tornillos drywall #6 × 1-1/4" de punta fina.','Tornillo fosfatizado de cabeza trompeta y ranura Phillips para fijación de placas de yeso cartón en soportes compatibles. Verifica el tipo y espesor del soporte antes de instalar. La presentación contiene 100 unidades y se vende por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000010','Calibre','#6');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000010','Largo','1-1/4 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000010','Terminación','Fosfatizado negro');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000010','Cabeza','Trompeta');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000010','Punta','Fina');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000011',0,'Tornillo drywall punta fina #6 × 1-1/2"','Genérica','Fijaciones',3490,40,'caja','100 unidades','100 tornillos drywall #6 × 1-1/2" de punta fina.','Tornillo fosfatizado de cabeza trompeta y ranura Phillips para fijación de placas de yeso cartón en soportes compatibles. Verifica el tipo y espesor del soporte antes de instalar. La presentación contiene 100 unidades y se vende por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000011','Calibre','#6');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000011','Largo','1-1/2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000011','Terminación','Fosfatizado negro');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000011','Cabeza','Trompeta');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000011','Punta','Fina');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000012',0,'Tornillo drywall punta fina #6 × 2"','Genérica','Fijaciones',3590,40,'caja','100 unidades','100 tornillos drywall #6 × 2" de punta fina.','Tornillo fosfatizado de cabeza trompeta y ranura Phillips para fijación de placas de yeso cartón en soportes compatibles. Verifica el tipo y espesor del soporte antes de instalar. La presentación contiene 100 unidades y se vende por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000012','Calibre','#6');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000012','Largo','2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000012','Terminación','Fosfatizado negro');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000012','Cabeza','Trompeta');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000012','Punta','Fina');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000013',0,'Tornillo drywall punta fina #6 × 2-1/2"','Genérica','Fijaciones',3690,40,'caja','100 unidades','100 tornillos drywall #6 × 2-1/2" de punta fina.','Tornillo fosfatizado de cabeza trompeta y ranura Phillips para fijación de placas de yeso cartón en soportes compatibles. Verifica el tipo y espesor del soporte antes de instalar. La presentación contiene 100 unidades y se vende por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000013','Calibre','#6');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000013','Largo','2-1/2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000013','Terminación','Fosfatizado negro');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000013','Cabeza','Trompeta');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000013','Punta','Fina');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000014',0,'Tornillo drywall punta fina #8 × 2"','Genérica','Fijaciones',3790,40,'caja','100 unidades','100 tornillos drywall #8 × 2" de punta fina.','Tornillo fosfatizado de cabeza trompeta y ranura Phillips para fijación de placas de yeso cartón en soportes compatibles. Verifica el tipo y espesor del soporte antes de instalar. La presentación contiene 100 unidades y se vende por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000014','Calibre','#8');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000014','Largo','2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000014','Terminación','Fosfatizado negro');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000014','Cabeza','Trompeta');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000014','Punta','Fina');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000015',0,'Tornillo drywall punta fina #8 × 2-1/2"','Genérica','Fijaciones',3890,40,'caja','100 unidades','100 tornillos drywall #8 × 2-1/2" de punta fina.','Tornillo fosfatizado de cabeza trompeta y ranura Phillips para fijación de placas de yeso cartón en soportes compatibles. Verifica el tipo y espesor del soporte antes de instalar. La presentación contiene 100 unidades y se vende por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000015','Calibre','#8');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000015','Largo','2-1/2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000015','Terminación','Fosfatizado negro');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000015','Cabeza','Trompeta');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000015','Punta','Fina');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000016',0,'Tornillo drywall punta fina #8 × 3"','Genérica','Fijaciones',3990,40,'caja','100 unidades','100 tornillos drywall #8 × 3" de punta fina.','Tornillo fosfatizado de cabeza trompeta y ranura Phillips para fijación de placas de yeso cartón en soportes compatibles. Verifica el tipo y espesor del soporte antes de instalar. La presentación contiene 100 unidades y se vende por caja.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000016','Calibre','#8');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000016','Largo','3 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000016','Terminación','Fosfatizado negro');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000016','Cabeza','Trompeta');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000016','Punta','Fina');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000017',0,'Tornillo autoperforante hexagonal #10 × 1"','Genérica','Fijaciones',5270,30,'bolsa','50 unidades','Bolsa de 50 autoperforantes hexagonales #10 × 1".','Tornillo de acero zincado con cabeza hexagonal, punta broca y arandela de sellado. Para fijaciones de planchas a soportes metálicos compatibles con su capacidad de perforación. Ajusta el torque para evitar deformar la arandela. Precio por bolsa de 50 unidades.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000017','Calibre','#10');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000017','Largo','1 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000017','Cabeza','Hexagonal');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000017','Punta','Broca');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000017','Incluye','Arandela de sellado');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000018',0,'Tornillo autoperforante hexagonal #10 × 1-1/2"','Genérica','Fijaciones',5350,30,'bolsa','50 unidades','Bolsa de 50 autoperforantes hexagonales #10 × 1-1/2".','Tornillo de acero zincado con cabeza hexagonal, punta broca y arandela de sellado. Para fijaciones de planchas a soportes metálicos compatibles con su capacidad de perforación. Ajusta el torque para evitar deformar la arandela. Precio por bolsa de 50 unidades.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000018','Calibre','#10');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000018','Largo','1-1/2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000018','Cabeza','Hexagonal');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000018','Punta','Broca');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000018','Incluye','Arandela de sellado');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000019',0,'Tornillo autoperforante hexagonal #10 × 2"','Genérica','Fijaciones',5430,30,'bolsa','50 unidades','Bolsa de 50 autoperforantes hexagonales #10 × 2".','Tornillo de acero zincado con cabeza hexagonal, punta broca y arandela de sellado. Para fijaciones de planchas a soportes metálicos compatibles con su capacidad de perforación. Ajusta el torque para evitar deformar la arandela. Precio por bolsa de 50 unidades.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000019','Calibre','#10');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000019','Largo','2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000019','Cabeza','Hexagonal');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000019','Punta','Broca');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000019','Incluye','Arandela de sellado');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000020',0,'Tornillo autoperforante hexagonal #12 × 2"','Genérica','Fijaciones',5510,30,'bolsa','50 unidades','Bolsa de 50 autoperforantes hexagonales #12 × 2".','Tornillo de acero zincado con cabeza hexagonal, punta broca y arandela de sellado. Para fijaciones de planchas a soportes metálicos compatibles con su capacidad de perforación. Ajusta el torque para evitar deformar la arandela. Precio por bolsa de 50 unidades.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000020','Calibre','#12');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000020','Largo','2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000020','Cabeza','Hexagonal');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000020','Punta','Broca');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000020','Incluye','Arandela de sellado');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000021',0,'Tornillo autoperforante hexagonal #12 × 2-1/2"','Genérica','Fijaciones',5590,30,'bolsa','50 unidades','Bolsa de 50 autoperforantes hexagonales #12 × 2-1/2".','Tornillo de acero zincado con cabeza hexagonal, punta broca y arandela de sellado. Para fijaciones de planchas a soportes metálicos compatibles con su capacidad de perforación. Ajusta el torque para evitar deformar la arandela. Precio por bolsa de 50 unidades.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000021','Calibre','#12');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000021','Largo','2-1/2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000021','Cabeza','Hexagonal');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000021','Punta','Broca');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000021','Incluye','Arandela de sellado');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000022',0,'Tornillo autoperforante hexagonal #12 × 3"','Genérica','Fijaciones',5670,30,'bolsa','50 unidades','Bolsa de 50 autoperforantes hexagonales #12 × 3".','Tornillo de acero zincado con cabeza hexagonal, punta broca y arandela de sellado. Para fijaciones de planchas a soportes metálicos compatibles con su capacidad de perforación. Ajusta el torque para evitar deformar la arandela. Precio por bolsa de 50 unidades.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000022','Calibre','#12');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000022','Largo','3 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000022','Cabeza','Hexagonal');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000022','Punta','Broca');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000022','Incluye','Arandela de sellado');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000023',0,'Perno hexagonal M6 × 30 mm','Genérica','Fijaciones',620,100,'unidad','1 perno','Perno hexagonal de acero zincado M6 × 30 mm.','Perno de rosca métrica para ensamblajes y fijaciones generales. Selecciona una tuerca de diámetro y paso compatibles. La tuerca y la arandela se venden por separado. El precio corresponde a un perno.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000023','Rosca','M6');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000023','Largo','30 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000023','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000023','Cabeza','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000024',0,'Perno hexagonal M6 × 50 mm','Genérica','Fijaciones',720,100,'unidad','1 perno','Perno hexagonal de acero zincado M6 × 50 mm.','Perno de rosca métrica para ensamblajes y fijaciones generales. Selecciona una tuerca de diámetro y paso compatibles. La tuerca y la arandela se venden por separado. El precio corresponde a un perno.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000024','Rosca','M6');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000024','Largo','50 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000024','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000024','Cabeza','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000025',0,'Perno hexagonal M8 × 40 mm','Genérica','Fijaciones',730,100,'unidad','1 perno','Perno hexagonal de acero zincado M8 × 40 mm.','Perno de rosca métrica para ensamblajes y fijaciones generales. Selecciona una tuerca de diámetro y paso compatibles. La tuerca y la arandela se venden por separado. El precio corresponde a un perno.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000025','Rosca','M8');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000025','Largo','40 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000025','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000025','Cabeza','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000026',0,'Perno hexagonal M8 × 60 mm','Genérica','Fijaciones',830,100,'unidad','1 perno','Perno hexagonal de acero zincado M8 × 60 mm.','Perno de rosca métrica para ensamblajes y fijaciones generales. Selecciona una tuerca de diámetro y paso compatibles. La tuerca y la arandela se venden por separado. El precio corresponde a un perno.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000026','Rosca','M8');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000026','Largo','60 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000026','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000026','Cabeza','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000027',0,'Perno hexagonal M10 × 50 mm','Genérica','Fijaciones',840,100,'unidad','1 perno','Perno hexagonal de acero zincado M10 × 50 mm.','Perno de rosca métrica para ensamblajes y fijaciones generales. Selecciona una tuerca de diámetro y paso compatibles. La tuerca y la arandela se venden por separado. El precio corresponde a un perno.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000027','Rosca','M10');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000027','Largo','50 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000027','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000027','Cabeza','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000028',0,'Perno hexagonal M10 × 80 mm','Genérica','Fijaciones',990,100,'unidad','1 perno','Perno hexagonal de acero zincado M10 × 80 mm.','Perno de rosca métrica para ensamblajes y fijaciones generales. Selecciona una tuerca de diámetro y paso compatibles. La tuerca y la arandela se venden por separado. El precio corresponde a un perno.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000028','Rosca','M10');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000028','Largo','80 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000028','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000028','Cabeza','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000029',0,'Tuerca hexagonal M6','Genérica','Fijaciones',1470,50,'bolsa','20 unidades','20 tuercas hexagonales de rosca métrica M6.','Tuerca de acero zincado para fijaciones con pernos y varillas roscadas compatibles. Comprueba el diámetro y el paso de rosca antes del montaje. Bolsa de 20 unidades; los pernos se venden por separado.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000029','Rosca','M6');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000029','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000029','Forma','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000030',0,'Tuerca hexagonal M8','Genérica','Fijaciones',1630,50,'bolsa','20 unidades','20 tuercas hexagonales de rosca métrica M8.','Tuerca de acero zincado para fijaciones con pernos y varillas roscadas compatibles. Comprueba el diámetro y el paso de rosca antes del montaje. Bolsa de 20 unidades; los pernos se venden por separado.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000030','Rosca','M8');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000030','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000030','Forma','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000031',0,'Tuerca hexagonal M10','Genérica','Fijaciones',1790,50,'bolsa','20 unidades','20 tuercas hexagonales de rosca métrica M10.','Tuerca de acero zincado para fijaciones con pernos y varillas roscadas compatibles. Comprueba el diámetro y el paso de rosca antes del montaje. Bolsa de 20 unidades; los pernos se venden por separado.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000031','Rosca','M10');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000031','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000031','Forma','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000032',0,'Tuerca hexagonal M12','Genérica','Fijaciones',1950,50,'bolsa','20 unidades','20 tuercas hexagonales de rosca métrica M12.','Tuerca de acero zincado para fijaciones con pernos y varillas roscadas compatibles. Comprueba el diámetro y el paso de rosca antes del montaje. Bolsa de 20 unidades; los pernos se venden por separado.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000032','Rosca','M12');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000032','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000032','Forma','Hexagonal');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000033',0,'Arandela plana para perno M6','Genérica','Fijaciones',1090,60,'bolsa','50 unidades','Bolsa de 50 arandelas planas para pernos M6.','Arandelas de acero zincado para distribuir la presión de apriete en ensamblajes. Selecciona el diámetro compatible con el perno. Presentación de 50 unidades; precio por bolsa.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000033','Compatibilidad','Perno M6');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000033','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000033','Tipo','Plana');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000034',0,'Arandela plana para perno M8','Genérica','Fijaciones',1190,60,'bolsa','50 unidades','Bolsa de 50 arandelas planas para pernos M8.','Arandelas de acero zincado para distribuir la presión de apriete en ensamblajes. Selecciona el diámetro compatible con el perno. Presentación de 50 unidades; precio por bolsa.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000034','Compatibilidad','Perno M8');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000034','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000034','Tipo','Plana');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000035',0,'Arandela plana para perno M10','Genérica','Fijaciones',1290,60,'bolsa','50 unidades','Bolsa de 50 arandelas planas para pernos M10.','Arandelas de acero zincado para distribuir la presión de apriete en ensamblajes. Selecciona el diámetro compatible con el perno. Presentación de 50 unidades; precio por bolsa.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000035','Compatibilidad','Perno M10');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000035','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000035','Tipo','Plana');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000036',0,'Arandela plana para perno M12','Genérica','Fijaciones',1390,60,'bolsa','50 unidades','Bolsa de 50 arandelas planas para pernos M12.','Arandelas de acero zincado para distribuir la presión de apriete en ensamblajes. Selecciona el diámetro compatible con el perno. Presentación de 50 unidades; precio por bolsa.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000036','Compatibilidad','Perno M12');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000036','Material','Acero zincado');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000036','Tipo','Plana');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000037',0,'Tarugo de nylon 6 mm','Genérica','Fijaciones',1890,45,'bolsa','50 unidades','50 tarugos de nylon para perforación de 6 mm.','Tarugo de expansión para fijaciones generales en soportes compatibles. Limpia la perforación y utiliza un tornillo de diámetro y longitud adecuados. La capacidad de fijación depende del soporte y de la instalación. Tornillos no incluidos.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000037','Diámetro de perforación','6 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000037','Material','Nylon');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000037','Incluye tornillos','No');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000038',0,'Tarugo de nylon 8 mm','Genérica','Fijaciones',2090,45,'bolsa','50 unidades','50 tarugos de nylon para perforación de 8 mm.','Tarugo de expansión para fijaciones generales en soportes compatibles. Limpia la perforación y utiliza un tornillo de diámetro y longitud adecuados. La capacidad de fijación depende del soporte y de la instalación. Tornillos no incluidos.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000038','Diámetro de perforación','8 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000038','Material','Nylon');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000038','Incluye tornillos','No');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000039',0,'Tarugo de nylon 10 mm','Genérica','Fijaciones',2290,45,'bolsa','50 unidades','50 tarugos de nylon para perforación de 10 mm.','Tarugo de expansión para fijaciones generales en soportes compatibles. Limpia la perforación y utiliza un tornillo de diámetro y longitud adecuados. La capacidad de fijación depende del soporte y de la instalación. Tornillos no incluidos.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000039','Diámetro de perforación','10 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000039','Material','Nylon');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000039','Incluye tornillos','No');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000040',0,'Tarugo de nylon 12 mm','Genérica','Fijaciones',2490,45,'bolsa','50 unidades','50 tarugos de nylon para perforación de 12 mm.','Tarugo de expansión para fijaciones generales en soportes compatibles. Limpia la perforación y utiliza un tornillo de diámetro y longitud adecuados. La capacidad de fijación depende del soporte y de la instalación. Tornillos no incluidos.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000040','Diámetro de perforación','12 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000040','Material','Nylon');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000040','Incluye tornillos','No');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000041',0,'Clavo corriente 1"','Genérica','Fijaciones',2490,35,'bolsa','1 kg','Bolsa de 1 kg de clavos corrientes de 1".','Clavos de acero de cabeza plana para uniones y trabajos generales en madera. Escoge el largo según el espesor de las piezas. El precio corresponde a una bolsa de 1 kg; la cantidad de clavos varía según su tamaño.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000041','Largo','1 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000041','Material','Acero');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000041','Cabeza','Plana');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000041','Peso neto','1 kg');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000042',0,'Clavo corriente 1-1/2"','Genérica','Fijaciones',2490,35,'bolsa','1 kg','Bolsa de 1 kg de clavos corrientes de 1-1/2".','Clavos de acero de cabeza plana para uniones y trabajos generales en madera. Escoge el largo según el espesor de las piezas. El precio corresponde a una bolsa de 1 kg; la cantidad de clavos varía según su tamaño.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000042','Largo','1-1/2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000042','Material','Acero');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000042','Cabeza','Plana');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000042','Peso neto','1 kg');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000043',0,'Clavo corriente 2"','Genérica','Fijaciones',2490,35,'bolsa','1 kg','Bolsa de 1 kg de clavos corrientes de 2".','Clavos de acero de cabeza plana para uniones y trabajos generales en madera. Escoge el largo según el espesor de las piezas. El precio corresponde a una bolsa de 1 kg; la cantidad de clavos varía según su tamaño.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000043','Largo','2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000043','Material','Acero');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000043','Cabeza','Plana');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000043','Peso neto','1 kg');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000044',0,'Clavo corriente 3"','Genérica','Fijaciones',2490,35,'bolsa','1 kg','Bolsa de 1 kg de clavos corrientes de 3".','Clavos de acero de cabeza plana para uniones y trabajos generales en madera. Escoge el largo según el espesor de las piezas. El precio corresponde a una bolsa de 1 kg; la cantidad de clavos varía según su tamaño.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000044','Largo','3 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000044','Material','Acero');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000044','Cabeza','Plana');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000044','Peso neto','1 kg');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000045',0,'Martillo de uña 16 oz','Genérica','Herramientas',8990,30,'unidad','1 martillo','Martillo de uña 16 oz. Presentación: 1 martillo.','Martillo para clavar y extraer clavos en trabajos de carpintería. Presentación: 1 martillo. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000045','Peso de cabeza','16 oz');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000045','Mango','Fibra de vidrio');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000046',0,'Destornillador Phillips PH2 × 100 mm','Genérica','Herramientas',2490,30,'unidad','1 destornillador','Destornillador Phillips PH2 × 100 mm. Presentación: 1 destornillador.','Destornillador manual con mango de agarre y punta Phillips. Presentación: 1 destornillador. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000046','Punta','PH2');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000046','Largo de varilla','100 mm');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000047',0,'Destornillador plano 6 × 100 mm','Genérica','Herramientas',2490,30,'unidad','1 destornillador','Destornillador plano 6 × 100 mm. Presentación: 1 destornillador.','Destornillador manual para tornillos de ranura recta. Presentación: 1 destornillador. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000047','Ancho de punta','6 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000047','Largo de varilla','100 mm');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000048',0,'Alicate universal 8 pulgadas','Genérica','Herramientas',6990,30,'unidad','1 alicate','Alicate universal 8 pulgadas. Presentación: 1 alicate.','Alicate para sujetar piezas y cortar alambres en tareas generales. No utilizar en circuitos energizados. Presentación: 1 alicate. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000048','Largo','8 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000048','Uso','Sujeción y corte');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000049',0,'Llave ajustable 10 pulgadas','Genérica','Herramientas',8990,30,'unidad','1 llave','Llave ajustable 10 pulgadas. Presentación: 1 llave.','Llave de apertura regulable para tuercas y pernos de distintas medidas. Presentación: 1 llave. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000049','Largo','10 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000049','Tipo','Ajustable');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000050',0,'Huincha de medir 5 m','Genérica','Herramientas',3990,30,'unidad','1 huincha','Huincha de medir 5 m. Presentación: 1 huincha.','Cinta retráctil con bloqueo para medir piezas y espacios. Presentación: 1 huincha. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000050','Longitud','5 m');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000050','Escala','Métrica');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000051',0,'Nivel de burbuja 60 cm','Genérica','Herramientas',7990,30,'unidad','1 nivel','Nivel de burbuja 60 cm. Presentación: 1 nivel.','Nivel manual para verificar la horizontalidad y verticalidad durante el montaje. Presentación: 1 nivel. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000051','Largo','60 cm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000051','Material del cuerpo','Aluminio');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000052',0,'Serrucho manual 20 pulgadas','Genérica','Herramientas',6990,30,'unidad','1 serrucho','Serrucho manual 20 pulgadas. Presentación: 1 serrucho.','Serrucho de hoja de acero para cortes manuales en madera. Presentación: 1 serrucho. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000052','Largo de hoja','20 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000052','Aplicación','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000053',0,'Cuchillo cartonero 18 mm','Genérica','Herramientas',1990,30,'unidad','1 cuchillo con hoja','Cuchillo cartonero 18 mm. Presentación: 1 cuchillo con hoja.','Cuchillo de hoja retráctil para cartón y materiales de corte manual. Presentación: 1 cuchillo con hoja. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000053','Ancho de hoja','18 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000053','Hoja','Segmentada');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000054',0,'Prensa rápida 150 mm','Genérica','Herramientas',5990,30,'unidad','1 prensa','Prensa rápida 150 mm. Presentación: 1 prensa.','Prensa para sostener piezas durante tareas de ensamblaje y encolado. Presentación: 1 prensa. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000054','Apertura máxima','150 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000054','Tipo','Apriete rápido');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000055',0,'Cinta aisladora negra 18 mm × 10 m','Genérica','Electricidad',990,30,'rollo','10 metros','Cinta aisladora negra 18 mm × 10 m. Presentación: 10 metros.','Cinta de PVC para organización y protección de uniones compatibles. Presentación: 10 metros. El precio se expresa por rollo; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000055','Ancho','18 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000055','Color','Negro');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000056',0,'Abrazadera plástica 100 × 2,5 mm','Genérica','Electricidad',1290,30,'bolsa','100 unidades','Abrazadera plástica 100 × 2,5 mm. Presentación: 100 unidades.','Amarras plásticas para agrupar cables y fijar elementos livianos. Presentación: 100 unidades. El precio se expresa por bolsa; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000056','Largo','100 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000056','Ancho','2,5 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000056','Color','Negro');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000057',0,'Abrazadera plástica 200 × 3,6 mm','Genérica','Electricidad',1990,30,'bolsa','100 unidades','Abrazadera plástica 200 × 3,6 mm. Presentación: 100 unidades.','Amarras plásticas de cierre dentado para organización de cables. Presentación: 100 unidades. El precio se expresa por bolsa; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000057','Largo','200 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000057','Ancho','3,6 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000057','Color','Negro');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000058',0,'Canaleta adhesiva 20 × 10 mm','Genérica','Electricidad',1490,30,'unidad','1 tramo de 2 metros','Canaleta adhesiva 20 × 10 mm. Presentación: 1 tramo de 2 metros.','Canaleta con tapa desmontable para ordenar cableado superficial. Presentación: 1 tramo de 2 metros. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000058','Sección','20 × 10 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000058','Material','PVC');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000058','Color','Blanco');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000059',0,'Canaleta adhesiva 40 × 16 mm','Genérica','Electricidad',2490,30,'unidad','1 tramo de 2 metros','Canaleta adhesiva 40 × 16 mm. Presentación: 1 tramo de 2 metros.','Canaleta de PVC con tapa para conducción superficial de cables. Presentación: 1 tramo de 2 metros. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000059','Sección','40 × 16 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000059','Material','PVC');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000059','Color','Blanco');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000060',0,'Caja de derivación sobrepuesta 100 × 100 mm','Genérica','Electricidad',1990,30,'unidad','1 caja con tapa','Caja de derivación sobrepuesta 100 × 100 mm. Presentación: 1 caja con tapa.','Caja para alojar uniones y organizar cableado en instalaciones compatibles. Presentación: 1 caja con tapa. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000060','Medidas','100 × 100 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000060','Montaje','Sobrepuesto');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000061',0,'Grapa para cable redondo 6 mm','Genérica','Electricidad',990,30,'bolsa','100 unidades','Grapa para cable redondo 6 mm. Presentación: 100 unidades.','Grapas para fijar cables redondos sobre superficies compatibles. Presentación: 100 unidades. El precio se expresa por bolsa; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000061','Diámetro de cable','6 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000061','Incluye','Clavo');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000062',0,'Tubo conduit PVC 20 mm','Genérica','Electricidad',1790,30,'unidad','1 tramo de 3 metros','Tubo conduit PVC 20 mm. Presentación: 1 tramo de 3 metros.','Tubo rígido para conducir cableado en instalaciones compatibles. Presentación: 1 tramo de 3 metros. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000062','Diámetro nominal','20 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000062','Material','PVC');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000063',0,'Codo PVC presión 20 mm 90°','Genérica','Gasfitería',390,30,'unidad','1 codo','Codo PVC presión 20 mm 90°. Presentación: 1 codo.','Accesorio para cambios de dirección en tuberías de PVC compatibles. Presentación: 1 codo. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000063','Diámetro','20 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000063','Ángulo','90°');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000063','Material','PVC');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000064',0,'Codo PVC presión 25 mm 90°','Genérica','Gasfitería',590,30,'unidad','1 codo','Codo PVC presión 25 mm 90°. Presentación: 1 codo.','Codo de PVC para conexiones por cementado con tuberías compatibles. Presentación: 1 codo. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000064','Diámetro','25 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000064','Ángulo','90°');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000064','Material','PVC');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000065',0,'Tee PVC presión 20 mm','Genérica','Gasfitería',490,30,'unidad','1 tee','Tee PVC presión 20 mm. Presentación: 1 tee.','Accesorio de tres vías para derivaciones en tuberías compatibles. Presentación: 1 tee. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000065','Diámetro','20 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000065','Material','PVC');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000066',0,'Copla PVC presión 20 mm','Genérica','Gasfitería',290,30,'unidad','1 copla','Copla PVC presión 20 mm. Presentación: 1 copla.','Copla para unir dos tramos de tubería PVC de igual diámetro. Presentación: 1 copla. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000066','Diámetro','20 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000066','Material','PVC');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000067',0,'Tapón PVC presión 20 mm','Genérica','Gasfitería',290,30,'unidad','1 tapón','Tapón PVC presión 20 mm. Presentación: 1 tapón.','Tapón para cerrar extremos de tuberías PVC compatibles. Presentación: 1 tapón. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000067','Diámetro','20 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000067','Material','PVC');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000068',0,'Cinta de teflón 12 mm × 10 m','Genérica','Gasfitería',790,30,'rollo','10 metros','Cinta de teflón 12 mm × 10 m. Presentación: 10 metros.','Cinta para sellar uniones roscadas compatibles en trabajos de gasfitería. Presentación: 10 metros. El precio se expresa por rollo; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000068','Ancho','12 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000068','Material','PTFE');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000069',0,'Adhesivo para PVC 250 ml','Genérica','Gasfitería',3490,30,'unidad','250 ml','Adhesivo para PVC 250 ml. Presentación: 250 ml.','Adhesivo para unión de tuberías y accesorios PVC compatibles. Sigue las instrucciones de aplicación y ventilación del envase. Presentación: 250 ml. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000069','Contenido neto','250 ml');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000069','Aplicación','PVC');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000070',0,'Abrazadera metálica 16–25 mm','Genérica','Gasfitería',690,30,'unidad','1 abrazadera','Abrazadera metálica 16–25 mm. Presentación: 1 abrazadera.','Abrazadera regulable para asegurar mangueras de diámetro compatible. Presentación: 1 abrazadera. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000070','Rango','16–25 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000070','Ajuste','Tornillo');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000071',0,'Brocha plana 1 pulgada','Genérica','Pinturas',990,30,'unidad','1 brocha','Brocha plana 1 pulgada. Presentación: 1 brocha.','Brocha para aplicar pintura en bordes y superficies pequeñas. Presentación: 1 brocha. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000071','Ancho','1 pulgada');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000071','Tipo','Plana');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000072',0,'Brocha plana 2 pulgadas','Genérica','Pinturas',1790,30,'unidad','1 brocha','Brocha plana 2 pulgadas. Presentación: 1 brocha.','Brocha plana para trabajos generales de pintura y terminaciones. Presentación: 1 brocha. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000072','Ancho','2 pulgadas');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000072','Tipo','Plana');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000073',0,'Rodillo de pintura 23 cm','Genérica','Pinturas',3990,30,'unidad','1 rodillo con mango','Rodillo de pintura 23 cm. Presentación: 1 rodillo con mango.','Rodillo para aplicar pintura sobre superficies compatibles con su cubierta. Presentación: 1 rodillo con mango. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000073','Ancho','23 cm');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000074',0,'Bandeja para pintura 25 cm','Genérica','Pinturas',1990,30,'unidad','1 bandeja','Bandeja para pintura 25 cm. Presentación: 1 bandeja.','Bandeja con zona de descarga para distribuir pintura en el rodillo. Presentación: 1 bandeja. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000074','Ancho','25 cm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000074','Material','Plástico');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000075',0,'Lija para madera grano 120','Genérica','Pinturas',490,30,'unidad','1 hoja','Lija para madera grano 120. Presentación: 1 hoja.','Hoja abrasiva para preparación y lijado intermedio de madera. Presentación: 1 hoja. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000075','Grano','120');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000075','Aplicación','Madera');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000076',0,'Cinta de enmascarar 24 mm × 40 m','Genérica','Pinturas',1490,30,'rollo','40 metros','Cinta de enmascarar 24 mm × 40 m. Presentación: 40 metros.','Cinta para delimitar bordes durante trabajos de pintura. Retira según las indicaciones del envase. Presentación: 40 metros. El precio se expresa por rollo; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000076','Ancho','24 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000076','Tipo','Enmascarar');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000077',0,'Yeso en polvo 5 kg','Genérica','Construcción',2990,30,'bolsa','5 kg','Yeso en polvo 5 kg. Presentación: 5 kg.','Yeso para reparaciones y terminaciones interiores en soportes compatibles. Presentación: 5 kg. El precio se expresa por bolsa; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000077','Peso neto','5 kg');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000077','Presentación','Polvo');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000078',0,'Mortero de reparación 25 kg','Genérica','Construcción',5990,30,'saco','25 kg','Mortero de reparación 25 kg. Presentación: 25 kg.','Mezcla para reparaciones sobre soportes compatibles. Prepara con agua según las indicaciones del fabricante. Presentación: 25 kg. El precio se expresa por saco; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000078','Peso neto','25 kg');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000078','Presentación','Mezcla seca');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000079',0,'Espátula de acero 80 mm','Genérica','Construcción',1990,30,'unidad','1 espátula','Espátula de acero 80 mm. Presentación: 1 espátula.','Espátula para aplicar masilla y retirar residuos en trabajos de preparación. Presentación: 1 espátula. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000079','Ancho de hoja','80 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000079','Material de hoja','Acero');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000080',0,'Llana lisa 280 × 120 mm','Genérica','Construcción',3990,30,'unidad','1 llana','Llana lisa 280 × 120 mm. Presentación: 1 llana.','Llana para extender y alisar materiales de revestimiento compatibles. Presentación: 1 llana. El precio se expresa por unidad; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000080','Medidas','280 × 120 mm');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000080','Superficie','Lisa');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000081',0,'Guantes de trabajo de cuero talla L','Genérica','Seguridad',3490,30,'pack','1 par','Guantes de trabajo de cuero talla L. Presentación: 1 par.','Par de guantes para manipulación general. Selecciona la protección apropiada según el riesgo de la tarea. Presentación: 1 par. El precio se expresa por pack; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000081','Talla','L');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000081','Material','Cuero');
INSERT INTO productos (id_producto,version,nombre,marca,categoria,precio_venta,stock,unidad_venta,contenido_presentacion,descripcion_corta,descripcion_larga,imagen,activo,fecha_creacion) VALUES ('6000000082',0,'Protector de rodillas de espuma','Genérica','Seguridad',4990,30,'pack','1 par','Protector de rodillas de espuma. Presentación: 1 par.','Par de rodilleras para apoyar las rodillas en tareas manuales sobre superficies compatibles. Presentación: 1 par. El precio se expresa por pack; el stock cuenta presentaciones completas.','/media/productos/sin-imagen.svg',true,CURRENT_TIMESTAMP(6));
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000082','Material','Espuma');
INSERT INTO producto_especificaciones (producto_id,clave,valor) VALUES ('6000000082','Ajuste','Correas');

--changeset ferrefix:catalogo-006 logicalFilePath:db/changelog/006-eliminar-version-producto.sql
ALTER TABLE productos DROP COLUMN version;

--changeset ferrefix:catalogo-007-ofertas
CREATE TABLE ofertas (
    indice INT NOT NULL PRIMARY KEY,
    imagen VARCHAR(255) NOT NULL,
    enlace VARCHAR(500) NOT NULL,
    alt VARCHAR(200) NOT NULL,
    fecha TIMESTAMP(6) NOT NULL,
    CONSTRAINT ck_oferta_indice CHECK (indice BETWEEN 0 AND 3)
);
--rollback DROP TABLE ofertas;

--changeset ferrefix:catalogo-008-descripcion-detalle
ALTER TABLE productos ADD COLUMN descripcion_detalle LONGTEXT NULL;
SET SESSION group_concat_max_len = 1000000;
UPDATE productos p
LEFT JOIN (
    SELECT producto_id, GROUP_CONCAT(CONCAT('<li><strong>',
        REPLACE(REPLACE(REPLACE(clave, '&', '&amp;'), '<', '&lt;'), '>', '&gt;'),
        ':</strong> ',
        REPLACE(REPLACE(REPLACE(valor, '&', '&amp;'), '<', '&lt;'), '>', '&gt;'),
        '</li>') ORDER BY clave SEPARATOR '') AS items
    FROM producto_especificaciones GROUP BY producto_id
) e ON e.producto_id = p.id_producto
SET p.descripcion_detalle = CONCAT('<p>',
    REPLACE(REPLACE(REPLACE(p.descripcion_larga, '&', '&amp;'), '<', '&lt;'), '>', '&gt;'), '</p>',
    IF(e.items IS NULL, '', CONCAT('<h3>Ficha técnica</h3><ul>', e.items, '</ul>')));
ALTER TABLE productos MODIFY descripcion_detalle LONGTEXT NOT NULL;
ALTER TABLE productos DROP COLUMN descripcion_larga;
DROP TABLE producto_especificaciones;
--rollback SELECT 1;

--changeset ferrefix:catalogo-009-publicidades-home
CREATE TABLE publicidades (
    id VARCHAR(36) NOT NULL PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    subtitulo VARCHAR(160) NOT NULL,
    enlace VARCHAR(500) NOT NULL,
    estilo VARCHAR(20) NOT NULL,
    tamano_titulo INT NOT NULL,
    tamano_subtitulo INT NOT NULL,
    activo BOOLEAN NOT NULL,
    orden INT NOT NULL,
    CONSTRAINT ck_publicidad_estilo CHECK (estilo IN ('cartel', 'seguridad', 'maderas')),
    CONSTRAINT ck_publicidad_titulo CHECK (tamano_titulo BETWEEN 28 AND 72),
    CONSTRAINT ck_publicidad_subtitulo CHECK (tamano_subtitulo BETWEEN 14 AND 32),
    CONSTRAINT ck_publicidad_orden CHECK (orden BETWEEN 0 AND 999)
);
INSERT INTO publicidades VALUES ('seguridad', 'Protección para la construcción: equípate seguro', '', '/catalogo?categoria=Seguridad', 'seguridad', 60, 24, true, 0);
INSERT INTO publicidades VALUES ('maderas', 'Maderas estructurales para tu construcción', '', '/catalogo?categoria=Maderas', 'maderas', 60, 24, true, 1);
ALTER TABLE ofertas
    ADD COLUMN publicidad_id VARCHAR(36) NOT NULL DEFAULT 'maderas',
    DROP PRIMARY KEY,
    ADD PRIMARY KEY (publicidad_id, indice),
    ADD CONSTRAINT fk_oferta_publicidad FOREIGN KEY (publicidad_id) REFERENCES publicidades(id);
--rollback ALTER TABLE ofertas DROP FOREIGN KEY fk_oferta_publicidad;
--rollback DELETE FROM ofertas WHERE publicidad_id <> 'maderas';
--rollback ALTER TABLE ofertas DROP PRIMARY KEY, DROP COLUMN publicidad_id, ADD PRIMARY KEY (indice);
--rollback DROP TABLE publicidades;

--changeset ferrefix:catalogo-010-home-inicial
CREATE TABLE home_inicial_estado (
    id INT NOT NULL PRIMARY KEY,
    inicializado BOOLEAN NOT NULL
);
INSERT INTO home_inicial_estado (id, inicializado) VALUES (1, false);
--rollback DROP TABLE home_inicial_estado;

--changeset ferrefix:catalogo-011-catalogo-inicial-30
-- Conserva 17 productos originales (sin el pack de tornillos) y 13 adicionales variados.
-- Solo desactiva IDs de la carga inicial: conserva registros, imagenes y productos propios.
-- No modificar los changesets anteriores: tambien deben funcionar en bases ya migradas.
UPDATE productos SET activo = false
WHERE id_producto IN (
    '5422223223', '6000000001', '6000000002', '6000000003', '6000000004',
    '6000000005', '6000000006', '6000000007', '6000000008', '6000000009',
    '6000000010', '6000000011', '6000000012', '6000000013', '6000000014',
    '6000000015', '6000000016', '6000000017', '6000000018', '6000000019',
    '6000000020', '6000000021', '6000000022', '6000000023', '6000000024',
    '6000000025', '6000000026', '6000000027', '6000000028', '6000000029',
    '6000000030', '6000000031', '6000000032', '6000000033', '6000000034',
    '6000000035', '6000000036', '6000000037', '6000000038', '6000000039',
    '6000000040', '6000000041', '6000000042', '6000000043', '6000000044',
    '6000000046', '6000000047', '6000000053', '6000000054', '6000000056',
    '6000000057', '6000000058', '6000000059', '6000000060', '6000000061',
    '6000000062', '6000000063', '6000000064', '6000000065', '6000000066',
    '6000000067', '6000000070', '6000000071', '6000000075', '6000000076',
    '6000000078', '6000000079', '6000000080', '6000000081', '6000000082'
);

--changeset ferrefix:catalogo-012-imagenes-productos
-- Fotografias convertidas a WebP en media/productos; actualiza tambien bases existentes.
UPDATE productos SET imagen = '/media/productos/martillo-una-16-oz.webp' WHERE id_producto = '6000000045';
UPDATE productos SET imagen = '/media/productos/alicate-universal-8-pulgadas.webp' WHERE id_producto = '6000000048';
UPDATE productos SET imagen = '/media/productos/llave-ajustable-10-pulgadas.webp' WHERE id_producto = '6000000049';
UPDATE productos SET imagen = '/media/productos/huincha-medir-5-m.webp' WHERE id_producto = '6000000050';
UPDATE productos SET imagen = '/media/productos/nivel-burbuja-60-cm.webp' WHERE id_producto = '6000000051';
UPDATE productos SET imagen = '/media/productos/serrucho-manual-20-pulgadas.webp' WHERE id_producto = '6000000052';
UPDATE productos SET imagen = '/media/productos/cinta-aisladora-negra.webp' WHERE id_producto = '6000000055';
UPDATE productos SET imagen = '/media/productos/cinta-teflon.webp' WHERE id_producto = '6000000068';
UPDATE productos SET imagen = '/media/productos/adhesivo-pvc-250-ml.webp' WHERE id_producto = '6000000069';
UPDATE productos SET imagen = '/media/productos/brocha-plana-2-pulgadas.webp' WHERE id_producto = '6000000072';
UPDATE productos SET imagen = '/media/productos/rodillo-pintura-23-cm.webp' WHERE id_producto = '6000000073';
UPDATE productos SET imagen = '/media/productos/bandeja-pintura-25-cm.webp' WHERE id_producto = '6000000074';
UPDATE productos SET imagen = '/media/productos/yeso-polvo-5-kg.webp' WHERE id_producto = '6000000077';

--changeset ferrefix:catalogo-013-inventario-pedidos
CREATE TABLE inventario_pedidos (
    id_pedido VARCHAR(36) NOT NULL PRIMARY KEY,
    aplicado BOOLEAN NOT NULL DEFAULT FALSE
);
CREATE TABLE inventario_pedido_items (
    id_pedido VARCHAR(36) NOT NULL,
    id_producto VARCHAR(36) NOT NULL,
    cantidad INT NOT NULL,
    PRIMARY KEY (id_pedido, id_producto),
    CONSTRAINT fk_inventario_pedido FOREIGN KEY (id_pedido) REFERENCES inventario_pedidos(id_pedido),
    CONSTRAINT ck_inventario_cantidad CHECK (cantidad BETWEEN 1 AND 999)
);
--rollback DROP TABLE inventario_pedido_items; DROP TABLE inventario_pedidos;

--changeset ferrefix:catalogo-014-version-inventario
--preconditions onFail:MARK_RAN onError:HALT
--precondition-sql-check expectedResult:0 SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = DATABASE() AND table_name = 'productos' AND column_name = 'version'
-- catalogo-006 retiro esta columna. La escritura optimista del inventario la necesita nuevamente.
ALTER TABLE productos ADD COLUMN version BIGINT NOT NULL DEFAULT 0;
-- Se conserva la columna en rollback para no invalidar escrituras ni versiones existentes.
--rollback SELECT 1;

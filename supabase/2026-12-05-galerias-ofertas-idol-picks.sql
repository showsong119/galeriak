-- GaleríaK · Primeras publicaciones de las galerías vacías: Ofertas K-Beauty y Productos de idols (2026-12-05)
-- Ejecutar con el workflow «ejecutar-sql» (ARCHIVO=supabase/2026-12-05-galerias-ofertas-idol-picks.sql) o en Supabase → SQL Editor.
-- Firmadas por la cuenta administradora (aparecen como Admin). Son guías del equipo, no reseñas inventadas de usuarios.
-- Se puede ejecutar varias veces: no repite publicaciones (comprueba gallery_id + título).
-- Sin fotos de idols ni marcas inventadas: solo reglas de uso y cómo verificar información.

insert into public.posts (gallery_id, author_id, title, body, created_at)
select v.gallery_id, a.id, v.title, v.body, now() - make_interval(days => v.dias)
  from (values
  ('ofertas', 'Cómo publicar una oferta que sí sirva: precio, tienda y enlace', 'Esta galería funciona distinto al resto del sitio: aquí lo que buscamos es que alguien pueda comprar bien y barato, no acumular publicaciones. Por eso una oferta solo sirve si trae tres datos y algo de contexto.

• Precio actual en pesos mexicanos, el que ves en la tienda hoy.
• Tienda o vendedor, con el nombre tal como aparece en la página.
• Enlace directo al producto, no a la portada de la tienda.

Si el enlace es de afiliado o alguien te pidió publicar el producto, dilo en el mismo post. La transparencia no le quita valor a una buena oferta: hace que la gente confíe.

💡 Antes de publicar, abre el enlace desde el celular y confirma que el precio, el tono o la talla siguen disponibles. Las ofertas cambian en horas y un precio viejo confunde más de lo que ayuda.

Un ejemplo de publicación clara: «Protector solar coreano SPF 50+ · $349 en (tienda) · enlace · envío gratis desde $499 · revisado hoy». Con eso cualquiera puede decidir en diez segundos.

Cuando la oferta se agote, edita el post o deja un comentario con «Agotado». Así nadie pierde el viaje a la tienda.

Si es tu primera compra de cosmética coreana, antes de mirar precios revisa cómo leer los empaques: /guias/etiquetas-coreanas/', 6),
  ('ofertas', 'Dónde comprar K-Beauty original en México: revisa esto antes de pagar', 'Comprar cosmética coreana en México es fácil; comprar la original y al precio correcto, no tanto. Antes de pagar en una tienda que no conoces, revisa estas señales.

• Datos de contacto reales: dirección, teléfono y un correo que contesten. Una tienda que solo tiene Instagram y no publica datos es una moneda al aire.
• Política de devoluciones y cambios escrita en la página. Si no existe, no hay a quién reclamar.
• Precios en pesos y con impuestos incluidos. Los precios en dólares sin impuestos casi siempre suben al pagar.
• Fotos propias del producto, no solo las imágenes del catálogo de la marca.
• Opiniones fuera de la tienda: busca el nombre del vendedor en grupos y en la comunidad antes de comprar.

💡 Regla simple: si el precio es la mitad que en todas las demás tiendas y el vendedor es nuevo, sospecha. Las tiendas serias no regalan un producto coreano de 40 ml a $99.

En marketplaces revisa quién es el vendedor y no solo la foto del anuncio. Muchos anuncios dicen «coreano» de productos fabricados en otro país: la etiqueta y el país de origen en la ficha te lo dicen.

Nunca mandes los datos de tu tarjeta por WhatsApp ni hagas transferencia a una cuenta personal. Si la tienda no tiene una pasarela de pago, no es una tienda.

Y si vas a comparar productos, esta guía de ingredientes te ayuda a saber qué estás pagando: /guias/ingredientes-k-beauty/', 4),
  ('ofertas', 'Cómo saber si una oferta es real: el truco del precio por mililitro', 'Un «50 % de descuento» puede ser verdad y aun así no ser una buena compra. Para comparar de verdad, usa el precio por mililitro y el precio por uso.

• Divide el precio entre los mililitros. Un sérum de 30 ml a $400 cuesta unos $13 por ml; otro de 50 ml a $550 cuesta unos $11 por ml.
• Revisa si el descuento es sobre un precio que existió. Si el «precio antes» es el doble del de otras tiendas, probablemente está inflado.
• Suma el envío. Una oferta con envío de $120 puede salir más caro que la tienda de al lado con envío incluido.
• Cuenta cupones y mínimo de compra. A veces conviene esperar a juntar el mínimo que comprar de prisa.
• Mira el tamaño de muestra. Los sets de minis son buena idea para probar, pero su precio por ml suele ser más alto.

💡 Guarda el enlace en una nota y vuelve a revisarlo en dos o tres días. Si la oferta es real, suele seguir; si desapareció, te ahorraste la prisa.

Un producto coreano bien conservado dura meses, pero no acumules: los protectores solares y los productos con vitamina C pierden fuerza con el tiempo. Compra lo que vas a usar en tres o cuatro meses.

¿Buscas una oferta concreta? Pídela en la galería con el producto y la tienda: la comunidad suele saber si el precio está bien.', 2),
  ('ofertas', 'Calendario de ofertas en México: cuándo conviene comprar K-Beauty', 'En México las rebajas grandes tienen fecha. Si no tienes prisa, esperar a estas temporadas te ahorra más que cualquier cupón suelto.

• Hot Sale: finales de mayo. Buen momento para protectores solares y básicos de rutina.
• Buen Fin: noviembre, normalmente alrededor del 20. Es la temporada más fuerte del año en México.
• 11.11 y Black Friday: mediados y finales de noviembre. Muchas tiendas de belleza se suman.
• Navidad y Reyes: sets y estuches; ojo con los sets armados que traen productos que no necesitas.
• Regreso a clases: agosto, buenas promociones en limpiadores y productos para piel grasa.

💡 Las fechas exactas cambian cada año. Antes de comprar, confirma en el sitio oficial de cada campaña qué tiendas participan: hay comercios que se cuelgan del nombre sin ofrecer descuentos reales.

En temporada conviene tener lista tu wishlist con precios de referencia. Si ya sabes que un sérum suele costar alrededor de $450, un «descuento» que lo deja en $430 no es una ganga, y uno que lo deja en $320 sí.

También revisa la fecha de caducidad al recibir y guarda tu comprobante. Si el producto llega abierto o distinto al anuncio, reclama el mismo día.

Para armar tu lista, esta guía de rutina coreana para principiantes te dice qué vale la pena: /guias/rutina-skincare-coreana/', 1),
  ('idol-picks', 'Qué es un idol pick y por qué en esta galería pedimos la fuente', '«Idol pick» es el producto que un artista dice usar o recomendar. Suena simple, pero en internet se convierte rápido en un rumor: una captura sin contexto, una lista sin autor, un video recortado.

En esta galería la regla es una sola: sin fuente, no se publica. No es desconfianza hacia quien publica; es la única forma de que la información sirva.

Qué sí cuenta como fuente:
• Video o entrevista en un canal oficial del grupo, de la agencia o del programa.
• Publicación del propio artista o de la marca en su cuenta oficial.
• Nota de prensa o comunicado de la marca anunciando una colaboración.

Qué no cuenta:
• Capturas de pantalla sin enlace.
• «Me lo dijo una amiga que trabaja en una tienda».
• Listas de blogs que no citan de dónde salió el dato.
• Videos de fans recortados, aunque parezcan oficiales.

💡 Si la fuente está en coreano, pega el enlace igual y traduce la frase clave en el post. Así cualquiera puede comprobarla.

Y una regla más: no subas fotos de idols tomadas de otras cuentas. Comparte el enlace a la publicación original. Además de ser lo correcto, evita problemas de derechos de autor y de imagen.

Con fuentes, esta galería se vuelve una lista confiable de productos para probar, no una colección de rumores.', 5),
  ('idol-picks', 'Cómo verificar un producto de idol en 4 pasos', 'Antes de publicar que tu idol usa algo, haz esta revisión de cuatro pasos. Toma cinco minutos y evita que la galería se llene de datos falsos.

Paso 1. Encuentra el momento exacto. Busca el video, la entrevista o la publicación y anota el minuto o la frase. Un enlace sin contexto se puede malinterpretar.

Paso 2. Revisa quién lo dice. ¿Lo dice el artista, la marca o un presentador? No es lo mismo «yo uso esto» que «esta marca nos patrocina el programa».

Paso 3. Confirma el producto. Muchos productos se parecen: mismo envase, otra línea, otro tono. Compara el nombre completo y la presentación en la página oficial de la marca.

Paso 4. Revisa la fecha. Una recomendación de hace cinco años puede ser de un producto descontinuado o reformulado. Si ya no se vende, dilo en el post.

💡 Si después de los cuatro pasos no estás seguro, publica la pregunta en lugar de la afirmación: «¿Alguien sabe qué producto es este?». La comunidad ayuda, y nadie queda mal.

Un post bien hecho se ve así: producto, marca, tipo de piel para el que funciona, enlace a la fuente y fecha. Con eso, quien lo lea puede decidir si le sirve, y no solo copiar la compra.', 3),
  ('idol-picks', 'Embajador, colaboración o uso personal: cómo distinguirlos', 'En K-Pop es normal que un artista tenga relación con una marca. El problema empieza cuando tratamos la publicidad como si fuera una recomendación personal. Estas son las tres situaciones que más se ven.

• Embajador: la marca lo anuncia oficialmente y el artista aparece en campañas. Que sea embajador no significa que use el producto todos los días.
• Colaboración pagada o canje: el artista recibe producto o dinero a cambio de mostrarlo. Debe estar indicado como publicidad o patrocinio.
• Uso personal: el artista lo menciona sin relación comercial, por ejemplo en un video mostrando su bolsa o su rutina. Es el caso que más nos interesa en esta galería.

💡 Cuando publiques, escribe en cuál de los tres casos cae. No es lo mismo «lo usa» que «lo promociona», y la diferencia cambia por completo lo que podemos esperar del producto.

También ojo con el contexto: una mención en un programa puede ser parte de una dinámica pagada por la marca. Si el video incluye el logo o el nombre del patrocinador, probablemente lo es.

Esta distinción no es para desprestigiar a nadie: los artistas viven de su trabajo y las colaboraciones son parte de él. Es para que compremos con información, y no con ilusión.', 2),
  ('idol-picks', 'Cómo leer una rutina de idol sin caer en engaños', 'Cuando un artista muestra su rutina, lo primero que aparece en redes son listas de «los 10 productos que usa». Casi siempre esas listas mezclan datos reales con inventos. Así puedes leerlas mejor.

• Fíjate en el orden. Una rutina suele ir de lo más ligero a lo más pesado: limpiador, tónico, esencia, sérum, crema y protector solar. Si una lista rompe ese orden, desconfía.
• Separa lo que se ve de lo que se dice. Un producto en el fondo del video no es una recomendación; solo está ahí.
• Revisa la temporada. Una persona con piel grasa en verano puede usar productos muy distintos en invierno, y su tipo de piel no es el tuyo.
• Desconfía de listas sin enlace. Si no hay fuente, es una lista hecha para vender, no para informar.

💡 Lo más útil de una rutina no es la marca: es el orden y la constancia. Puedes copiar la estructura con productos que se venden en México y que estén dentro de tu presupuesto.

Si estás armando la tuya, empieza por lo básico: limpiador suave, hidratante y protector solar. Nuestra guía de rutina coreana para principiantes explica cada paso: /guias/rutina-skincare-coreana/

Y si vas a comprar un protector solar coreano, revisa primero esta guía para no pagar de más: /guias/protector-solar-coreano/', 1)
  ) as v(gallery_id, title, body, dias)
  cross join (select id from public.profiles where role = 'admin' order by created_at limit 1) a
 where not exists (select 1 from public.posts p where p.gallery_id = v.gallery_id and p.title = v.title);

select gallery_id, count(*) as publicaciones
  from public.posts where gallery_id in ('ofertas', 'idol-picks')
 group by gallery_id order by gallery_id;

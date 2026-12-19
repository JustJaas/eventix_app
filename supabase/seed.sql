insert into public.events
  (title, description, category, city, venue, starts_at, price, capacity, available_seats)
values
  ('Festival de Jazz Andino', 'Una noche de jazz con bandas locales e invitados internacionales.', 'music', 'Cusco', 'Teatro Municipal', date_trunc('day', now()) + interval '6 days 19 hours', 35.00, 200, 200),
  ('Concierto Sinfónico de Verano', 'La orquesta sinfónica interpreta piezas clásicas al aire libre.', 'music', 'Lima', 'Parque de la Exposición', date_trunc('day', now()) + interval '10 days 20 hours', 50.00, 500, 500),
  ('Noche de Cumbia en Vivo', 'Las mejores agrupaciones de cumbia en un solo escenario.', 'music', 'Arequipa', 'Centro de Convenciones', date_trunc('day', now()) + interval '3 days 21 hours', 20.00, 300, 8),
  ('Meetup de Flutter', 'Charlas relámpago sobre Flutter, Riverpod y diseño de sistemas.', 'tech', 'Lima', 'Hub de Innovación', date_trunc('day', now()) + interval '4 days 18 hours', 0.00, 80, 80),
  ('Hackathon de Datos Abiertos', 'Fin de semana para construir soluciones con datos públicos.', 'tech', 'Cusco', 'Universidad Nacional', date_trunc('day', now()) + interval '12 days 9 hours', 10.00, 120, 120),
  ('Congreso de Inteligencia Artificial', 'Dos días de ponencias y talleres sobre IA aplicada.', 'tech', 'Arequipa', 'Hotel Colonial', date_trunc('day', now()) + interval '20 days 9 hours', 90.00, 250, 250),
  ('Maratón de la Ciudad 10K', 'Carrera urbana de 10 kilómetros con kit para los corredores.', 'sports', 'Lima', 'Costa Verde', date_trunc('day', now()) + interval '8 days 7 hours', 25.00, 1000, 1000),
  ('Torneo de Vóley Amateur', 'Equipos mixtos compiten por el trofeo de la temporada.', 'sports', 'Cusco', 'Coliseo Cerrado', date_trunc('day', now()) + interval '5 days 15 hours', 5.00, 150, 150),
  ('Exposición de Arte Contemporáneo', 'Obras de artistas emergentes de la región.', 'art', 'Arequipa', 'Galería del Centro', date_trunc('day', now()) + interval '2 days 11 hours', 0.00, 60, 60),
  ('Taller de Cerámica Tradicional', 'Aprende técnicas ancestrales de la mano de maestros ceramistas.', 'art', 'Cusco', 'Casa de la Cultura', date_trunc('day', now()) + interval '7 days 10 hours', 30.00, 20, 20),
  ('Festival Gastronómico del Sur', 'Más de 40 cocineros presentan platos típicos y de autor.', 'food', 'Arequipa', 'Plaza Mayor', date_trunc('day', now()) + interval '9 days 12 hours', 15.00, 600, 600),
  ('Cata de Cafés de Altura', 'Degustación guiada de cafés de especialidad de la región.', 'food', 'Lima', 'Casa del Café', date_trunc('day', now()) + interval '14 days 16 hours', 18.00, 40, 3);

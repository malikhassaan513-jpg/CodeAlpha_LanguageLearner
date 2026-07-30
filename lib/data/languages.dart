import '../models/language_data.dart';

class LanguageContent {
  static final Map<String, List<LessonContent>> spanish = {
    'vocabulary': _spanishVocabulary,
    'phrases': _spanishPhrases,
    'grammar': _spanishGrammar,
    'numbers': _spanishNumbers,
    'greetings': _spanishGreetings,
    'conversations': _spanishConversations,
  };

  static final Map<String, String> languageNames = {
    'spanish': 'Español',
    'french': 'Français',
    'german': 'Deutsch',
    'italian': 'Italiano',
  };

  static final Map<String, String> languageFlags = {
    'spanish': '🇪🇸',
    'french': '🇫🇷',
    'german': '🇩🇪',
    'italian': '🇮🇹',
  };

  static List<LessonContent> getLessons(String langCode, String category) {
    switch (langCode) {
      case 'spanish': return spanish[category] ?? [];
      default: return spanish[category] ?? [];
    }
  }

  static List<String> getCategories() {
    return ['vocabulary', 'phrases', 'grammar', 'numbers', 'greetings', 'conversations'];
  }
}

final _spanishVocabulary = [
  LessonContent(id: 'vocab_1', title: 'Common Objects', description: 'Everyday objects around you', category: 'vocabulary', level: 1, words: [
    WordItem(word: 'La mesa', translation: 'The table', pronunciation: 'lah MEH-sah', exampleSentence: 'La mesa es de madera.', exampleTranslation: 'The table is made of wood.'),
    WordItem(word: 'La silla', translation: 'The chair', pronunciation: 'lah SEE-yah', exampleSentence: 'Siéntate en la silla.', exampleTranslation: 'Sit on the chair.'),
    WordItem(word: 'La puerta', translation: 'The door', pronunciation: 'lah PWEHR-tah', exampleSentence: 'Abre la puerta por favor.', exampleTranslation: 'Open the door please.'),
    WordItem(word: 'La ventana', translation: 'The window', pronunciation: 'lah vehn-TAH-nah', exampleSentence: 'La ventana está abierta.', exampleTranslation: 'The window is open.'),
    WordItem(word: 'El libro', translation: 'The book', pronunciation: 'el LEE-broh', exampleSentence: 'Leo un libro interesante.', exampleTranslation: 'I read an interesting book.'),
    WordItem(word: 'El agua', translation: 'The water', pronunciation: 'el AH-gwah', exampleSentence: 'Quiero un vaso de agua.', exampleTranslation: 'I want a glass of water.'),
    WordItem(word: 'La casa', translation: 'The house', pronunciation: 'lah KAH-sah', exampleSentence: 'Mi casa es pequeña.', exampleTranslation: 'My house is small.'),
    WordItem(word: 'El coche', translation: 'The car', pronunciation: 'el KOH-cheh', exampleSentence: 'El coche es rojo.', exampleTranslation: 'The car is red.'),
  ]),
  LessonContent(id: 'vocab_2', title: 'Food & Drinks', description: 'Names of foods and beverages', category: 'vocabulary', level: 1, words: [
    WordItem(word: 'La comida', translation: 'The food', pronunciation: 'lah koh-MEE-dah', exampleSentence: 'La comida está deliciosa.', exampleTranslation: 'The food is delicious.'),
    WordItem(word: 'El pan', translation: 'The bread', pronunciation: 'el pahn', exampleSentence: 'Compro pan fresco.', exampleTranslation: 'I buy fresh bread.'),
    WordItem(word: 'La fruta', translation: 'The fruit', pronunciation: 'lah FROO-tah', exampleSentence: 'Me gusta la fruta.', exampleTranslation: 'I like fruit.'),
    WordItem(word: 'La leche', translation: 'The milk', pronunciation: 'lah LEH-cheh', exampleSentence: 'Bebo leche cada día.', exampleTranslation: 'I drink milk every day.'),
    WordItem(word: 'El café', translation: 'The coffee', pronunciation: 'el kah-FEH', exampleSentence: 'El café está caliente.', exampleTranslation: 'The coffee is hot.'),
  ]),
  LessonContent(id: 'vocab_3', title: 'Colors & Shapes', description: 'Learn colors and shapes', category: 'vocabulary', level: 2, words: [
    WordItem(word: 'Rojo', translation: 'Red', pronunciation: 'ROH-hoh', exampleSentence: 'Me gusta el color rojo.', exampleTranslation: 'I like the color red.'),
    WordItem(word: 'Azul', translation: 'Blue', pronunciation: 'ah-SOOL', exampleSentence: 'El cielo es azul.', exampleTranslation: 'The sky is blue.'),
    WordItem(word: 'Verde', translation: 'Green', pronunciation: 'BEHR-deh', exampleSentence: 'La hierba es verde.', exampleTranslation: 'The grass is green.'),
    WordItem(word: 'Amarillo', translation: 'Yellow', pronunciation: 'ah-mah-REE-yoh', exampleSentence: 'El sol es amarillo.', exampleTranslation: 'The sun is yellow.'),
    WordItem(word: 'Negro', translation: 'Black', pronunciation: 'NEH-groh', exampleSentence: 'Tengo un gato negro.', exampleTranslation: 'I have a black cat.'),
    WordItem(word: 'Blanco', translation: 'White', pronunciation: 'BLAHN-koh', exampleSentence: 'La nieve es blanca.', exampleTranslation: 'The snow is white.'),
  ]),
  LessonContent(id: 'vocab_4', title: 'Family Members', description: 'Words for family and relatives', category: 'vocabulary', level: 2, words: [
    WordItem(word: 'La madre', translation: 'The mother', pronunciation: 'lah MAH-dreh', exampleSentence: 'Mi madre cocina bien.', exampleTranslation: 'My mother cooks well.'),
    WordItem(word: 'El padre', translation: 'The father', pronunciation: 'el PAH-dreh', exampleSentence: 'Mi padre trabaja mucho.', exampleTranslation: 'My father works a lot.'),
    WordItem(word: 'El hermano', translation: 'The brother', pronunciation: 'el ehr-MAH-noh', exampleSentence: 'Tengo un hermano mayor.', exampleTranslation: 'I have an older brother.'),
    WordItem(word: 'La hermana', translation: 'The sister', pronunciation: 'lah ehr-MAH-nah', exampleSentence: 'Mi hermana estudia medicina.', exampleTranslation: 'My sister studies medicine.'),
    WordItem(word: 'El abuelo', translation: 'The grandfather', pronunciation: 'el ah-BWEH-loh', exampleSentence: 'Mi abuelo tiene 80 años.', exampleTranslation: 'My grandfather is 80 years old.'),
  ]),
  LessonContent(id: 'vocab_5', title: 'Animals', description: 'Common animal names', category: 'vocabulary', level: 2, words: [
    WordItem(word: 'El perro', translation: 'The dog', pronunciation: 'el PEH-rroh', exampleSentence: 'El perro corre rápido.', exampleTranslation: 'The dog runs fast.'),
    WordItem(word: 'El gato', translation: 'The cat', pronunciation: 'el GAH-toh', exampleSentence: 'El gato duerme en el sofá.', exampleTranslation: 'The cat sleeps on the sofa.'),
    WordItem(word: 'El pájaro', translation: 'The bird', pronunciation: 'el PAH-hah-roh', exampleSentence: 'El pájaro canta por la mañana.', exampleTranslation: 'The bird sings in the morning.'),
    WordItem(word: 'El pez', translation: 'The fish', pronunciation: 'el pehz', exampleSentence: 'El pez nada en el agua.', exampleTranslation: 'The fish swims in the water.'),
  ]),
  LessonContent(id: 'vocab_6', title: 'Body Parts', description: 'Parts of the human body', category: 'vocabulary', level: 3, words: [
    WordItem(word: 'La cabeza', translation: 'The head', pronunciation: 'lah kah-BEH-sah', exampleSentence: 'Me duele la cabeza.', exampleTranslation: 'My head hurts.'),
    WordItem(word: 'La mano', translation: 'The hand', pronunciation: 'lah MAH-noh', exampleSentence: 'Lávate las manos.', exampleTranslation: 'Wash your hands.'),
    WordItem(word: 'El ojo', translation: 'The eye', pronunciation: 'el OH-hoh', exampleSentence: 'Tiene ojos azules.', exampleTranslation: 'He has blue eyes.'),
    WordItem(word: 'La boca', translation: 'The mouth', pronunciation: 'lah BOH-kah', exampleSentence: 'Abre la boca.', exampleTranslation: 'Open your mouth.'),
    WordItem(word: 'El corazón', translation: 'The heart', pronunciation: 'el koh-rah-SOHN', exampleSentence: 'El corazón late rápido.', exampleTranslation: 'The heart beats fast.'),
  ]),
  LessonContent(id: 'vocab_7', title: 'Clothing', description: 'Names of clothing items', category: 'vocabulary', level: 3, words: [
    WordItem(word: 'La camisa', translation: 'The shirt', pronunciation: 'lah kah-MEE-sah', exampleSentence: 'La camisa es blanca.', exampleTranslation: 'The shirt is white.'),
    WordItem(word: 'Los pantalones', translation: 'The pants', pronunciation: 'lohs pahn-tah-LOH-nehs', exampleSentence: 'Los pantalones son azules.', exampleTranslation: 'The pants are blue.'),
    WordItem(word: 'El zapato', translation: 'The shoe', pronunciation: 'el sah-PAH-toh', exampleSentence: 'Necesito zapatos nuevos.', exampleTranslation: 'I need new shoes.'),
    WordItem(word: 'El vestido', translation: 'The dress', pronunciation: 'el vehs-TEE-doh', exampleSentence: 'El vestido es hermoso.', exampleTranslation: 'The dress is beautiful.'),
  ]),
  LessonContent(id: 'vocab_8', title: 'Places & Directions', description: 'Locations and navigation', category: 'vocabulary', level: 3, words: [
    WordItem(word: 'La escuela', translation: 'The school', pronunciation: 'lah ehs-KWEH-lah', exampleSentence: 'Los niños van a la escuela.', exampleTranslation: 'The children go to school.'),
    WordItem(word: 'El hospital', translation: 'The hospital', pronunciation: 'el ohs-pee-TAHL', exampleSentence: 'El hospital está cerca.', exampleTranslation: 'The hospital is near.'),
    WordItem(word: 'La playa', translation: 'The beach', pronunciation: 'lah PLAH-yah', exampleSentence: 'Vamos a la playa.', exampleTranslation: 'Let\'s go to the beach.'),
    WordItem(word: 'El mercado', translation: 'The market', pronunciation: 'el mehr-KAH-doh', exampleSentence: 'Compro fruta en el mercado.', exampleTranslation: 'I buy fruit at the market.'),
  ]),
  LessonContent(id: 'vocab_9', title: 'Weather & Nature', description: 'Weather conditions and nature', category: 'vocabulary', level: 3, words: [
    WordItem(word: 'El sol', translation: 'The sun', pronunciation: 'el sohl', exampleSentence: 'El sol brilla hoy.', exampleTranslation: 'The sun shines today.'),
    WordItem(word: 'La lluvia', translation: 'The rain', pronunciation: 'lah YOO-bee-ah', exampleSentence: 'La lluvia cae suavemente.', exampleTranslation: 'The rain falls softly.'),
    WordItem(word: 'La nieve', translation: 'The snow', pronunciation: 'lah NYEH-veh', exampleSentence: 'La nieve es blanca y fría.', exampleTranslation: 'The snow is white and cold.'),
    WordItem(word: 'El viento', translation: 'The wind', pronunciation: 'el BYEHN-toh', exampleSentence: 'El viento sopla fuerte.', exampleTranslation: 'The wind blows strong.'),
  ]),
  LessonContent(id: 'vocab_10', title: 'Emotions', description: 'How to express feelings', category: 'vocabulary', level: 3, words: [
    WordItem(word: 'Feliz', translation: 'Happy', pronunciation: 'FEH-lees', exampleSentence: 'Estoy muy feliz hoy.', exampleTranslation: 'I am very happy today.'),
    WordItem(word: 'Triste', translation: 'Sad', pronunciation: 'TREES-teh', exampleSentence: 'Ella está triste.', exampleTranslation: 'She is sad.'),
    WordItem(word: 'Enojado', translation: 'Angry', pronunciation: 'eh-noh-HAH-doh', exampleSentence: 'Él está enojado.', exampleTranslation: 'He is angry.'),
    WordItem(word: 'Cansado', translation: 'Tired', pronunciation: 'kahn-SAH-doh', exampleSentence: 'Estoy cansado después del trabajo.', exampleTranslation: 'I am tired after work.'),
    WordItem(word: 'Emocionado', translation: 'Excited', pronunciation: 'eh-moh-see-oh-NAH-doh', exampleSentence: 'Estamos emocionados por el viaje.', exampleTranslation: 'We are excited about the trip.'),
  ]),
];

final _spanishPhrases = [
  LessonContent(id: 'phr_1', title: 'Basic Courtesies', description: 'Polite expressions', category: 'phrases', level: 1, words: [
    WordItem(word: 'Por favor', translation: 'Please', pronunciation: 'pohr fah-BOHR', exampleSentence: 'Un café, por favor.', exampleTranslation: 'A coffee, please.'),
    WordItem(word: 'Gracias', translation: 'Thank you', pronunciation: 'GRAH-see-ahs', exampleSentence: 'Muchas gracias por tu ayuda.', exampleTranslation: 'Thank you very much for your help.'),
    WordItem(word: 'De nada', translation: 'You\'re welcome', pronunciation: 'deh NAH-dah', exampleSentence: 'De nada, con gusto.', exampleTranslation: 'You\'re welcome, with pleasure.'),
    WordItem(word: 'Lo siento', translation: 'I\'m sorry', pronunciation: 'loh SYEHN-toh', exampleSentence: 'Lo siento, llegué tarde.', exampleTranslation: 'I\'m sorry, I arrived late.'),
    WordItem(word: 'Perdón', translation: 'Excuse me / Pardon', pronunciation: 'pehr-DOHN', exampleSentence: '¡Perdón! No te vi.', exampleTranslation: 'Sorry! I didn\'t see you.'),
  ]),
  LessonContent(id: 'phr_2', title: 'Common Questions', description: 'Everyday questions', category: 'phrases', level: 1, words: [
    WordItem(word: '¿Cómo estás?', translation: 'How are you?', pronunciation: 'KOH-moh ehs-TAHS', exampleSentence: 'Hola, ¿cómo estás?', exampleTranslation: 'Hello, how are you?'),
    WordItem(word: '¿Qué haces?', translation: 'What are you doing?', pronunciation: 'keh AH-sehs', exampleSentence: '¿Qué haces esta noche?', exampleTranslation: 'What are you doing tonight?'),
    WordItem(word: '¿Dónde está?', translation: 'Where is it?', pronunciation: 'DOHN-deh ehs-TAH', exampleSentence: '¿Dónde está el banco?', exampleTranslation: 'Where is the bank?'),
    WordItem(word: '¿Cuánto cuesta?', translation: 'How much does it cost?', pronunciation: 'KWAHN-toh KWEHS-tah', exampleSentence: '¿Cuánto cuesta esto?', exampleTranslation: 'How much does this cost?'),
  ]),
  LessonContent(id: 'phr_3', title: 'Shopping Phrases', description: 'Useful phrases for shopping', category: 'phrases', level: 2, words: [
    WordItem(word: 'Estoy mirando', translation: 'I\'m just looking', pronunciation: 'ehs-TOY mee-RAHN-doh', exampleSentence: 'No gracias, estoy mirando.', exampleTranslation: 'No thanks, I\'m just looking.'),
    WordItem(word: '¿Tiene esto en otro color?', translation: 'Do you have this in another color?', pronunciation: 'TYEH-neh EHS-toh ehn OH-troh koh-LOHR', exampleSentence: '¿Tiene esto en otro color?', exampleTranslation: 'Do you have this in another color?'),
    WordItem(word: 'Es demasiado caro', translation: 'It\'s too expensive', pronunciation: 'ehs deh-mah-SYAH-doh KAH-roh', exampleSentence: 'No lo compro, es demasiado caro.', exampleTranslation: 'I won\'t buy it, it\'s too expensive.'),
  ]),
  LessonContent(id: 'phr_4', title: 'Restaurant Phrases', description: 'Ordering food and dining', category: 'phrases', level: 2, words: [
    WordItem(word: 'La cuenta, por favor', translation: 'The bill, please', pronunciation: 'lah KWEHN-tah pohr fah-BOHR', exampleSentence: 'Señor, la cuenta por favor.', exampleTranslation: 'Sir, the bill please.'),
    WordItem(word: 'Quisiera ordenar', translation: 'I would like to order', pronunciation: 'kee-SYEH-rah ohr-deh-NAHR', exampleSentence: 'Quisiera ordenar el pollo.', exampleTranslation: 'I would like to order the chicken.'),
    WordItem(word: '¡Qué delicioso!', translation: 'How delicious!', pronunciation: 'keh deh-lee-SYOH-soh', exampleSentence: '¡Qué delicioso está esto!', exampleTranslation: 'How delicious this is!'),
  ]),
  LessonContent(id: 'phr_5', title: 'Travel Phrases', description: 'Essential travel expressions', category: 'phrases', level: 3, words: [
    WordItem(word: '¿A qué hora sale el autobús?', translation: 'What time does the bus leave?', pronunciation: 'ah keh OH-rah SAH-leh el ow-toh-BOOS', exampleSentence: '¿A qué hora sale el autobús?', exampleTranslation: 'What time does the bus leave?'),
    WordItem(word: 'Necesito un taxi', translation: 'I need a taxi', pronunciation: 'neh-seh-SEE-toh oon TAHK-see', exampleSentence: 'Necesito un taxi al aeropuerto.', exampleTranslation: 'I need a taxi to the airport.'),
    WordItem(word: '¿Dónde puedo cambiar dinero?', translation: 'Where can I exchange money?', pronunciation: 'DOHN-deh PWEH-doh kahm-BYAHR dee-NEH-roh', exampleSentence: '¿Dónde puedo cambiar dólares?', exampleTranslation: 'Where can I exchange dollars?'),
  ]),
  LessonContent(id: 'phr_6', title: 'Emergency Phrases', description: 'Important phrases for emergencies', category: 'phrases', level: 3, words: [
    WordItem(word: '¡Ayuda!', translation: 'Help!', pronunciation: 'ah-YOO-dah', exampleSentence: '¡Ayuda! ¡Necesito ayuda!', exampleTranslation: 'Help! I need help!'),
    WordItem(word: 'Llame a una ambulancia', translation: 'Call an ambulance', pronunciation: 'YAH-meh ah OO-nah ahm-boo-LAHN-see-ah', exampleSentence: '¡Llame a una ambulancia rápido!', exampleTranslation: 'Call an ambulance quickly!'),
    WordItem(word: 'He perdido mi pasaporte', translation: 'I lost my passport', pronunciation: 'eh pehr-DEE-doh mee pah-sah-POHR-teh', exampleSentence: 'He perdido mi pasaporte, ¿qué hago?', exampleTranslation: 'I lost my passport, what do I do?'),
  ]),
];

final _spanishGrammar = [
  LessonContent(id: 'gram_1', title: 'Articles: El & La', description: 'Definite articles in Spanish', category: 'grammar', level: 1, words: [
    WordItem(word: 'El', translation: 'The (masculine)', pronunciation: 'el', exampleSentence: 'El libro es interesante.', exampleTranslation: 'The book is interesting.'),
    WordItem(word: 'La', translation: 'The (feminine)', pronunciation: 'lah', exampleSentence: 'La casa es grande.', exampleTranslation: 'The house is big.'),
    WordItem(word: 'Los', translation: 'The (masculine plural)', pronunciation: 'lohs', exampleSentence: 'Los perros son amigos.', exampleTranslation: 'The dogs are friends.'),
    WordItem(word: 'Las', translation: 'The (feminine plural)', pronunciation: 'lahs', exampleSentence: 'Las flores son bonitas.', exampleTranslation: 'The flowers are pretty.'),
  ], grammarRule: 'Spanish nouns have gender. Use "el" for masculine singular, "la" for feminine singular, "los" for masculine plural, "las" for feminine plural.', grammarExplanation: 'Most nouns ending in -o are masculine, most ending in -a are feminine.'),
  LessonContent(id: 'gram_2', title: 'Ser vs Estar', description: 'Two ways to say "to be"', category: 'grammar', level: 2, words: [
    WordItem(word: 'Soy', translation: 'I am (permanent)', pronunciation: 'soy', exampleSentence: 'Soy de España.', exampleTranslation: 'I am from Spain.'),
    WordItem(word: 'Estoy', translation: 'I am (temporary)', pronunciation: 'ehs-TOY', exampleSentence: 'Estoy cansado.', exampleTranslation: 'I am tired.'),
    WordItem(word: 'Eres', translation: 'You are (permanent)', pronunciation: 'EH-rehs', exampleSentence: 'Eres inteligente.', exampleTranslation: 'You are intelligent.'),
    WordItem(word: 'Estás', translation: 'You are (temporary)', pronunciation: 'ehs-TAHS', exampleSentence: 'Estás feliz hoy.', exampleTranslation: 'You are happy today.'),
  ], grammarRule: '"Ser" is used for permanent traits (nationality, profession, personality). "Estar" is used for temporary states (emotions, location, conditions).', grammarExplanation: 'Ser: soy/eres/es/somos/son | Estar: estoy/estás/está/estamos/están'),
  LessonContent(id: 'gram_3', title: 'Regular Verbs - AR', description: 'Conjugating -AR verbs', category: 'grammar', level: 2, words: [
    WordItem(word: 'Hablar', translation: 'To speak', pronunciation: 'ah-BLAHR', exampleSentence: 'Yo hablo español.', exampleTranslation: 'I speak Spanish.'),
    WordItem(word: 'Cantar', translation: 'To sing', pronunciation: 'kahn-TAHR', exampleSentence: 'Ella canta muy bien.', exampleTranslation: 'She sings very well.'),
    WordItem(word: 'Bailar', translation: 'To dance', pronunciation: 'by-LAHR', exampleSentence: 'Nosotros bailamos salsa.', exampleTranslation: 'We dance salsa.'),
    WordItem(word: 'Trabajar', translation: 'To work', pronunciation: 'trah-BAH-hahr', exampleSentence: 'Ellos trabajan en Madrid.', exampleTranslation: 'They work in Madrid.'),
  ], grammarRule: 'AR verbs: drop -AR, add -o, -as, -a, -amos, -áis, -an', grammarExplanation: 'hablo, hablas, habla, hablamos, habláis, hablan'),
  LessonContent(id: 'gram_4', title: 'Regular Verbs - ER/IR', description: 'Conjugating -ER and -IR verbs', category: 'grammar', level: 2, words: [
    WordItem(word: 'Comer', translation: 'To eat', pronunciation: 'koh-MEHR', exampleSentence: 'Yo como fruta.', exampleTranslation: 'I eat fruit.'),
    WordItem(word: 'Vivir', translation: 'To live', pronunciation: 'bee-BEER', exampleSentence: 'Vivo en Barcelona.', exampleTranslation: 'I live in Barcelona.'),
    WordItem(word: 'Escribir', translation: 'To write', pronunciation: 'ehs-kree-BEER', exampleSentence: 'Ella escribe cartas.', exampleTranslation: 'She writes letters.'),
    WordItem(word: 'Leer', translation: 'To read', pronunciation: 'leh-EHR', exampleSentence: 'Leemos libros cada día.', exampleTranslation: 'We read books every day.'),
  ], grammarRule: 'ER verbs: drop -ER, add -o, -es, -e, -emos, -éis, -en. IR verbs: drop -IR, add -o, -es, -e, -imos, -ís, -en.', grammarExplanation: 'Como/comes/come/comemos/coméis/comen | Vivo/vives/vive/vivimos/vivís/viven'),
  LessonContent(id: 'gram_5', title: 'Tener - To Have', description: 'The irregular verb "tener"', category: 'grammar', level: 3, words: [
    WordItem(word: 'Tengo', translation: 'I have', pronunciation: 'TEHN-goh', exampleSentence: 'Tengo un perro.', exampleTranslation: 'I have a dog.'),
    WordItem(word: 'Tienes', translation: 'You have', pronunciation: 'TYEH-nehs', exampleSentence: 'Tienes una casa bonita.', exampleTranslation: 'You have a pretty house.'),
    WordItem(word: 'Tiene', translation: 'He/she has', pronunciation: 'TYEH-neh', exampleSentence: 'Ella tiene tres hijos.', exampleTranslation: 'She has three children.'),
    WordItem(word: 'Tenemos', translation: 'We have', pronunciation: 'teh-NEH-mohs', exampleSentence: 'Tenemos mucho trabajo.', exampleTranslation: 'We have a lot of work.'),
  ], grammarRule: '"Tener" is a stem-changing and irregular verb. It is also used in many idioms like "tener hambre" (to be hungry).', grammarExplanation: 'Tengo, tienes, tiene, tenemos, tenéis, tienen'),
  LessonContent(id: 'gram_6', title: 'Ir - To Go', description: 'The irregular verb "ir"', category: 'grammar', level: 3, words: [
    WordItem(word: 'Voy', translation: 'I go', pronunciation: 'voy', exampleSentence: 'Voy a la playa.', exampleTranslation: 'I go to the beach.'),
    WordItem(word: 'Vas', translation: 'You go', pronunciation: 'vahs', exampleSentence: '¿Vas al trabajo?', exampleTranslation: 'Are you going to work?'),
    WordItem(word: 'Va', translation: 'He/she goes', pronunciation: 'vah', exampleSentence: 'Él va al mercado.', exampleTranslation: 'He goes to the market.'),
    WordItem(word: 'Vamos', translation: 'We go', pronunciation: 'VAH-mohs', exampleSentence: 'Vamos a cenar juntos.', exampleTranslation: 'We go to dinner together.'),
  ], grammarRule: '"Ir" is completely irregular: voy, vas, va, vamos, vais, van. Use "ir + a + infinitive" to talk about the near future.', grammarExplanation: 'Voy, vas, va, vamos, vais, van | Voy a estudiar = I am going to study'),
];

final _spanishNumbers = [
  LessonContent(id: 'num_1', title: 'Numbers 1-10', description: 'Learn to count from 1 to 10', category: 'numbers', level: 1, words: [
    WordItem(word: 'Uno', translation: 'One', pronunciation: 'OO-noh', exampleSentence: 'Tengo un libro.', exampleTranslation: 'I have one book.'),
    WordItem(word: 'Dos', translation: 'Two', pronunciation: 'dohs', exampleSentence: 'Dos cafés por favor.', exampleTranslation: 'Two coffees please.'),
    WordItem(word: 'Tres', translation: 'Three', pronunciation: 'trehs', exampleSentence: 'Tres gatos en casa.', exampleTranslation: 'Three cats at home.'),
    WordItem(word: 'Cuatro', translation: 'Four', pronunciation: 'KWAH-troh', exampleSentence: 'Cuatro estaciones hay.', exampleTranslation: 'There are four seasons.'),
    WordItem(word: 'Cinco', translation: 'Five', pronunciation: 'SEEN-koh', exampleSentence: 'Cinco dedos en la mano.', exampleTranslation: 'Five fingers on the hand.'),
    WordItem(word: 'Seis', translation: 'Six', pronunciation: 'says', exampleSentence: 'Seis sillas en la mesa.', exampleTranslation: 'Six chairs at the table.'),
    WordItem(word: 'Siete', translation: 'Seven', pronunciation: 'SYEH-teh', exampleSentence: 'Siete días en la semana.', exampleTranslation: 'Seven days in the week.'),
    WordItem(word: 'Ocho', translation: 'Eight', pronunciation: 'OH-choh', exampleSentence: 'Ocho horas de trabajo.', exampleTranslation: 'Eight hours of work.'),
    WordItem(word: 'Nueve', translation: 'Nine', pronunciation: 'NWEH-veh', exampleSentence: 'Nueve meses de escuela.', exampleTranslation: 'Nine months of school.'),
    WordItem(word: 'Diez', translation: 'Ten', pronunciation: 'dee-EHS', exampleSentence: 'Diez dedos en total.', exampleTranslation: 'Ten fingers in total.'),
  ]),
  LessonContent(id: 'num_2', title: 'Numbers 11-20', description: 'Continue counting to twenty', category: 'numbers', level: 1, words: [
    WordItem(word: 'Once', translation: 'Eleven', pronunciation: 'OHN-seh', exampleSentence: 'Once personas en la fila.', exampleTranslation: 'Eleven people in line.'),
    WordItem(word: 'Doce', translation: 'Twelve', pronunciation: 'DOH-seh', exampleSentence: 'Doce meses en el año.', exampleTranslation: 'Twelve months in a year.'),
    WordItem(word: 'Trece', translation: 'Thirteen', pronunciation: 'TREH-seh', exampleSentence: 'Trece años de edad.', exampleTranslation: 'Thirteen years old.'),
    WordItem(word: 'Catorce', translation: 'Fourteen', pronunciation: 'kah-TOHR-seh', exampleSentence: 'Catorce días son dos semanas.', exampleTranslation: 'Fourteen days is two weeks.'),
    WordItem(word: 'Quince', translation: 'Fifteen', pronunciation: 'KEEN-seh', exampleSentence: 'Quince minutos de descanso.', exampleTranslation: 'Fifteen minutes of break.'),
    WordItem(word: 'Veinte', translation: 'Twenty', pronunciation: 'BAYN-teh', exampleSentence: 'Veinte estudiantes en clase.', exampleTranslation: 'Twenty students in class.'),
  ]),
  LessonContent(id: 'num_3', title: 'Numbers 21-100', description: 'Counting to one hundred', category: 'numbers', level: 2, words: [
    WordItem(word: 'Veintiuno', translation: 'Twenty-one', pronunciation: 'bayn-tee-OO-noh', exampleSentence: 'Veintiuno es un número primo.', exampleTranslation: 'Twenty-one is a prime number.'),
    WordItem(word: 'Treinta', translation: 'Thirty', pronunciation: 'TRAYN-tah', exampleSentence: 'Treinta días tiene el mes.', exampleTranslation: 'Thirty days has the month.'),
    WordItem(word: 'Cincuenta', translation: 'Fifty', pronunciation: 'seen-KWEHN-tah', exampleSentence: 'Cincuenta por ciento.', exampleTranslation: 'Fifty percent.'),
    WordItem(word: 'Cien', translation: 'One hundred', pronunciation: 'see-ehn', exampleSentence: 'Cien años de soledad.', exampleTranslation: 'One hundred years of solitude.'),
  ]),
  LessonContent(id: 'num_4', title: 'Ordinal Numbers', description: 'First, second, third...', category: 'numbers', level: 2, words: [
    WordItem(word: 'Primero', translation: 'First', pronunciation: 'pree-MEH-roh', exampleSentence: 'El primero de la fila.', exampleTranslation: 'The first in line.'),
    WordItem(word: 'Segundo', translation: 'Second', pronunciation: 'seh-GOON-doh', exampleSentence: 'El segundo piso.', exampleTranslation: 'The second floor.'),
    WordItem(word: 'Tercero', translation: 'Third', pronunciation: 'tehr-SEH-roh', exampleSentence: 'El tercer intento.', exampleTranslation: 'The third attempt.'),
    WordItem(word: 'Quinto', translation: 'Fifth', pronunciation: 'KEEN-toh', exampleSentence: 'El quinto elemento.', exampleTranslation: 'The fifth element.'),
  ]),
  LessonContent(id: 'num_5', title: 'Time & Date', description: 'Telling time and dates', category: 'numbers', level: 3, words: [
    WordItem(word: '¿Qué hora es?', translation: 'What time is it?', pronunciation: 'keh OH-rah ehs', exampleSentence: '¿Qué hora es en Madrid?', exampleTranslation: 'What time is it in Madrid?'),
    WordItem(word: 'Es la una', translation: 'It\'s one o\'clock', pronunciation: 'ehs lah OO-nah', exampleSentence: 'Es la una de la tarde.', exampleTranslation: 'It\'s one in the afternoon.'),
    WordItem(word: 'Son las dos', translation: 'It\'s two o\'clock', pronunciation: 'sohn lahs dohs', exampleSentence: 'Son las dos de la mañana.', exampleTranslation: 'It\'s two in the morning.'),
    WordItem(word: 'Hoy es lunes', translation: 'Today is Monday', pronunciation: 'oy ehs LOO-nehs', exampleSentence: 'Hoy es lunes, hay trabajo.', exampleTranslation: 'Today is Monday, there is work.'),
  ]),
];

final _spanishGreetings = [
  LessonContent(id: 'greet_1', title: 'Basic Greetings', description: 'Hello and goodbye', category: 'greetings', level: 1, words: [
    WordItem(word: 'Hola', translation: 'Hello', pronunciation: 'OH-lah', exampleSentence: '¡Hola! ¿Cómo estás?', exampleTranslation: 'Hello! How are you?'),
    WordItem(word: 'Buenos días', translation: 'Good morning', pronunciation: 'BWEH-nohs DEE-ahs', exampleSentence: 'Buenos días, señor García.', exampleTranslation: 'Good morning, Mr. Garcia.'),
    WordItem(word: 'Buenas tardes', translation: 'Good afternoon', pronunciation: 'BWEH-nahs TAHR-dehs', exampleSentence: 'Buenas tardes, ¿en qué puedo ayudarle?', exampleTranslation: 'Good afternoon, how can I help you?'),
    WordItem(word: 'Buenas noches', translation: 'Good evening/night', pronunciation: 'BWEH-nahs NOH-chehs', exampleSentence: 'Buenas noches, que descanses.', exampleTranslation: 'Good night, rest well.'),
    WordItem(word: 'Adiós', translation: 'Goodbye', pronunciation: 'ah-dee-OHS', exampleSentence: 'Adiós, nos vemos mañana.', exampleTranslation: 'Goodbye, see you tomorrow.'),
  ]),
  LessonContent(id: 'greet_2', title: 'Introducing Yourself', description: 'How to introduce yourself', category: 'greetings', level: 1, words: [
    WordItem(word: 'Me llamo...', translation: 'My name is...', pronunciation: 'meh YAH-moh', exampleSentence: 'Me llamo María.', exampleTranslation: 'My name is María.'),
    WordItem(word: 'Mucho gusto', translation: 'Nice to meet you', pronunciation: 'MOO-choh GOOS-toh', exampleSentence: 'Mucho gusto, soy Carlos.', exampleTranslation: 'Nice to meet you, I\'m Carlos.'),
    WordItem(word: 'Soy de...', translation: 'I am from...', pronunciation: 'soy deh', exampleSentence: 'Soy de los Estados Unidos.', exampleTranslation: 'I am from the United States.'),
    WordItem(word: '¿De dónde eres?', translation: 'Where are you from?', pronunciation: 'deh DOHN-deh EH-rehs', exampleSentence: '¿De dónde eres?', exampleTranslation: 'Where are you from?'),
  ]),
  LessonContent(id: 'greet_3', title: 'Polite Introductions', description: 'Formal introductions', category: 'greetings', level: 2, words: [
    WordItem(word: 'Le presento a...', translation: 'Let me introduce you to...', pronunciation: 'leh preh-SEHN-toh ah', exampleSentence: 'Le presento a mi jefe.', exampleTranslation: 'Let me introduce you to my boss.'),
    WordItem(word: 'Encantado', translation: 'Delighted/Charmed', pronunciation: 'ehn-kahn-TAH-doh', exampleSentence: 'Encantado de conocerle.', exampleTranslation: 'Delighted to meet you.'),
    WordItem(word: '¿Cómo se llama usted?', translation: 'What is your name? (formal)', pronunciation: 'KOH-moh seh YAH-mah oos-TEHD', exampleSentence: '¿Cómo se llama usted?', exampleTranslation: 'What is your name?'),
  ]),
  LessonContent(id: 'greet_4', title: 'Responses & Follow-ups', description: 'Responding to greetings', category: 'greetings', level: 2, words: [
    WordItem(word: 'Muy bien, gracias', translation: 'Very well, thanks', pronunciation: 'moo-ee byehn GRAH-see-ahs', exampleSentence: 'Muy bien, gracias, ¿y tú?', exampleTranslation: 'Very well, thanks, and you?'),
    WordItem(word: '¿Qué tal?', translation: 'How\'s it going?', pronunciation: 'keh tahl', exampleSentence: '¿Qué tal todo?', exampleTranslation: 'How\'s everything?'),
    WordItem(word: 'Más o menos', translation: 'So-so', pronunciation: 'mahs oh MEH-nohs', exampleSentence: 'Más o menos, gracias.', exampleTranslation: 'So-so, thanks.'),
  ]),
  LessonContent(id: 'greet_5', title: 'Special Occasion Greetings', description: 'Holidays and special events', category: 'greetings', level: 3, words: [
    WordItem(word: 'Feliz cumpleaños', translation: 'Happy birthday', pronunciation: 'feh-LEES koom-pleh-AH-nyohs', exampleSentence: '¡Feliz cumpleaños, amigo!', exampleTranslation: 'Happy birthday, friend!'),
    WordItem(word: 'Feliz Navidad', translation: 'Merry Christmas', pronunciation: 'feh-LEES nah-vee-DAHD', exampleSentence: '¡Feliz Navidad y próspero Año Nuevo!', exampleTranslation: 'Merry Christmas and Happy New Year!'),
    WordItem(word: 'Felicidades', translation: 'Congratulations', pronunciation: 'feh-lee-see-DAH-dehs', exampleSentence: '¡Felicidades por tu graduación!', exampleTranslation: 'Congratulations on your graduation!'),
  ]),
  LessonContent(id: 'greet_6', title: 'Phone Greetings', description: 'How to answer and start calls', category: 'greetings', level: 3, words: [
    WordItem(word: '¿Diga?', translation: 'Hello? (on phone)', pronunciation: 'DEE-gah', exampleSentence: '¿Diga? Sí, soy yo.', exampleTranslation: 'Hello? Yes, it\'s me.'),
    WordItem(word: '¿Aló?', translation: 'Hello? (phone, Latin Am.)', pronunciation: 'ah-LOH', exampleSentence: '¿Aló? ¿Con quién hablo?', exampleTranslation: 'Hello? Who am I speaking with?'),
    WordItem(word: 'Un momento, por favor', translation: 'One moment, please', pronunciation: 'oon moh-MEHN-toh pohr fah-BOHR', exampleSentence: 'Un momento, por favor, ahora le paso.', exampleTranslation: 'One moment please, I\'ll transfer you now.'),
  ]),
];

final _spanishConversations = [
  LessonContent(id: 'conv_1', title: 'At a Café', description: 'Ordering at a café', category: 'conversations', level: 1, words: [
    WordItem(word: 'Camarero, por favor', translation: 'Waiter, please', pronunciation: 'kah-mah-REH-roh pohr fah-BOHR', exampleSentence: 'Camarero, la carta por favor.', exampleTranslation: 'Waiter, the menu please.'),
    WordItem(word: 'Quiero un café', translation: 'I want a coffee', pronunciation: 'KYEH-roh oon kah-FEH', exampleSentence: 'Quiero un café con leche.', exampleTranslation: 'I want a coffee with milk.'),
    WordItem(word: '¿Algo más?', translation: 'Anything else?', pronunciation: 'AHL-goh mahs', exampleSentence: '¿Algo más? No, eso es todo.', exampleTranslation: 'Anything else? No, that\'s all.'),
  ]),
  LessonContent(id: 'conv_2', title: 'Asking for Directions', description: 'Finding your way', category: 'conversations', level: 2, words: [
    WordItem(word: '¿Dónde queda...?', translation: 'Where is...?', pronunciation: 'DOHN-deh KEH-dah', exampleSentence: '¿Dónde queda la estación de tren?', exampleTranslation: 'Where is the train station?'),
    WordItem(word: 'Siga derecho', translation: 'Go straight', pronunciation: 'SEE-gah deh-REH-choh', exampleSentence: 'Siga derecho dos cuadras.', exampleTranslation: 'Go straight two blocks.'),
    WordItem(word: 'A la izquierda', translation: 'To the left', pronunciation: 'ah lah ees-KYEHR-dah', exampleSentence: 'Gire a la izquierda.', exampleTranslation: 'Turn left.'),
    WordItem(word: 'A la derecha', translation: 'To the right', pronunciation: 'ah lah deh-REH-chah', exampleSentence: 'El museo está a la derecha.', exampleTranslation: 'The museum is on the right.'),
  ]),
  LessonContent(id: 'conv_3', title: 'At the Market', description: 'Buying groceries', category: 'conversations', level: 2, words: [
    WordItem(word: '¿Cuánto cuesta el kilo?', translation: 'How much is the kilo?', pronunciation: 'KWAHN-toh KWEHS-tah el KEE-loh', exampleSentence: '¿Cuánto cuesta el kilo de manzanas?', exampleTranslation: 'How much is the kilo of apples?'),
    WordItem(word: 'Póngame medio kilo', translation: 'Give me half a kilo', pronunciation: 'POHN-gah-meh MEH-dyoh KEE-loh', exampleSentence: 'Póngame medio kilo de tomates.', exampleTranslation: 'Give me half a kilo of tomatoes.'),
    WordItem(word: '¿Tiene cambio?', translation: 'Do you have change?', pronunciation: 'TYEH-neh KAHM-byoh', exampleSentence: '¿Tiene cambio de 50 euros?', exampleTranslation: 'Do you have change for 50 euros?'),
  ]),
  LessonContent(id: 'conv_4', title: 'Making Friends', description: 'Social conversations', category: 'conversations', level: 2, words: [
    WordItem(word: '¿Te gusta...?', translation: 'Do you like...?', pronunciation: 'teh GOOS-tah', exampleSentence: '¿Te gusta la música latina?', exampleTranslation: 'Do you like Latin music?'),
    WordItem(word: '¿Quieres salir?', translation: 'Do you want to go out?', pronunciation: 'KYEH-rehs sah-LEER', exampleSentence: '¿Quieres salir a cenar?', exampleTranslation: 'Do you want to go out for dinner?'),
    WordItem(word: 'Estoy de acuerdo', translation: 'I agree', pronunciation: 'ehs-TOY deh ah-KWEHR-doh', exampleSentence: 'Estoy de acuerdo contigo.', exampleTranslation: 'I agree with you.'),
  ]),
  LessonContent(id: 'conv_5', title: 'At the Doctor', description: 'Medical conversations', category: 'conversations', level: 3, words: [
    WordItem(word: 'Me duele aquí', translation: 'It hurts here', pronunciation: 'meh DWEH-leh ah-KEE', exampleSentence: 'Doctor, me duele aquí.', exampleTranslation: 'Doctor, it hurts here.'),
    WordItem(word: 'Tengo fiebre', translation: 'I have a fever', pronunciation: 'TEHN-goh FYEH-breh', exampleSentence: 'Tengo fiebre desde ayer.', exampleTranslation: 'I have had a fever since yesterday.'),
    WordItem(word: 'Necesito una receta', translation: 'I need a prescription', pronunciation: 'neh-seh-SEE-toh OO-nah reh-SEH-tah', exampleSentence: 'Necesito una receta para este medicamento.', exampleTranslation: 'I need a prescription for this medication.'),
  ]),
  LessonContent(id: 'conv_6', title: 'Job Interview', description: 'Professional conversations', category: 'conversations', level: 3, words: [
    WordItem(word: '¿Cuál es su experiencia?', translation: 'What is your experience?', pronunciation: 'kwahl ehs soo ehs-peh-ree-EHN-see-ah', exampleSentence: '¿Cuál es su experiencia laboral?', exampleTranslation: 'What is your work experience?'),
    WordItem(word: 'Tengo experiencia en...', translation: 'I have experience in...', pronunciation: 'TEHN-goh ehs-peh-ree-EHN-see-ah ehn', exampleSentence: 'Tengo experiencia en ventas.', exampleTranslation: 'I have experience in sales.'),
    WordItem(word: '¿Cuándo puedo empezar?', translation: 'When can I start?', pronunciation: 'KWAHN-doh PWEH-doh ehm-peh-SAHR', exampleSentence: '¿Cuándo puedo empezar a trabajar?', exampleTranslation: 'When can I start working?'),
  ]),
];

Map<String, List<LessonContent>> getContentForLanguage(String langCode) {
  switch (langCode) {
    case 'spanish': return LanguageContent.spanish;
    default: return LanguageContent.spanish;
  }
}

List<String> getAvailableLanguages() {
  return ['spanish', 'french', 'german', 'italian'];
}

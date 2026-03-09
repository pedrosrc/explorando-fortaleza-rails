puts "Criando Categorias..."

categories_data = [
  { name: "Praia", description: "Locais à beira-mar ideais para banho ou apreciação.", icon: "🏖️", slug: "praia" },
  { name: "Natureza", description: "Parques, reservas ecológicas e muito verde.", icon: "🌳", slug: "natureza" },
  { name: "Estudos", description: "Bibliotecas, museus ou ambientes calmos.", icon: "📚", slug: "estudos" },
  { name: "Bar", description: "Locais para beber e curtir a vida noturna.", icon: "🍻", slug: "bar" },
  { name: "Restaurantes", description: "Excelentes opções para saborear a gastronomia.", icon: "🍽️", slug: "restaurantes" },
  { name: "Lazer", description: "Opções de entretenimento geral.", icon: "🎡", slug: "lazer" },
  { name: "Cultura & Arte", description: "Teatros, museus e atrações históricas.", icon: "🎭", slug: "cultura-e-arte" },
  { name: "Esportes", description: "Locais focados em práticas esportivas.", icon: "⚽", slug: "esportes" }
]

categories = {}
categories_data.each do |cat_data|
  category = Category.find_or_create_by!(slug: cat_data[:slug]) do |c|
    c.name = cat_data[:name]
    c.description = cat_data[:description]
    c.icon = cat_data[:icon]
  end
  categories[category.slug.to_sym] = category
end

puts "Criados #{Category.count} Categories."
puts "Criando Places interessantes em Fortaleza e atrelando categorias..."

places_data = [
  {
    name: "Praia de Iracema",
    description: "Famosa praia de Fortaleza com vida noturna vibrante e o clássico pôr do sol.",
    content: "Localizada na área nobre da cidade, a Praia de Iracema é um convite para caminhadas no calçadão, apreciar a vista e desfrutar dos muitos bares e restaurantes ao redor. Conta com um dos mais bonitos pores do sol do Ceará.",
    address: "Praia de Iracema, Fortaleza - CE",
    latitude: -3.7196,
    longitude: -38.5134,
    cats: [ :praia, :lazer, :bar ]
  },
  {
    name: "Mercado Central de Fortaleza",
    description: "Maior centro de artesanato do Nordeste.",
    content: "O Mercado Central possui centenas de lojas oferecendo o que há de melhor no artesanato cearense, com opções que vão desde rendas, redes de descanso, cachaças regionais e castanhas.",
    address: "Av. Alberto Nepomuceno, 199 - Centro, Fortaleza - CE, 60055-000",
    latitude: -3.7225,
    longitude: -38.5255,
    cats: [ :lazer, :"cultura-e-arte" ]
  },
  {
    name: "Centro Dragão do Mar de Arte e Cultura",
    description: "Espaço cultural icônico.",
    content: "O 'Dragão' é o coração cultural de Fortaleza, abrigando museus, teatros, cinemas, planetário e uma praça verde sempre movimentada. Além da parte diurna, o entorno concentra bares famosos na noite.",
    address: "R. Dragão do Mar, 81 - Praia de Iracema, Fortaleza - CE, 60060-390",
    latitude: -3.7208,
    longitude: -38.5173,
    cats: [ :"cultura-e-arte", :lazer, :bar ]
  },
  {
    name: "Praia do Futuro",
    description: "Tradicional praia de Fortaleza conhecida pelas barracas estruturadas.",
    content: "Considerada a melhor praia para banho e mergulho dentro do perímetro urbano. Sem dúvida, o maior atrativo são as megabarracas, com piscinas, shows de humor de noite e caranguejada.",
    address: "Praia do Futuro, Fortaleza - CE",
    latitude: -3.7431,
    longitude: -38.4553,
    cats: [ :praia, :restaurantes, :lazer ]
  },
  {
    name: "Beira Mar de Fortaleza",
    description: "O calçadão mais famoso e movimentado do estado.",
    content: "Ideal para prática de esportes ao ar livre como corrida e ciclismo. De quebra apresenta o mercado do peixe, a tradicional feirinha de artesanato e a vista belíssima do mar.",
    address: "Av. Beira Mar, Fortaleza - CE",
    latitude: -3.7275,
    longitude: -38.4891,
    cats: [ :praia, :esportes, :lazer ]
  },
  {
    name: "Parque Ecológico do Cocó",
    description: "Um dos maiores parques urbanos da América do Sul.",
    content: "Um oásis verde em meio aos arranha-céus, perfeito para piqueniques, trilhas curtas e passeios de barco pelas águas tranquilas do Rio Cocó apreciando os manguezais.",
    address: "Av. Padre Antônio Tomás, s/n - Cocó, Fortaleza - CE",
    latitude: -3.7423,
    longitude: -38.4816,
    cats: [ :natureza, :lazer, :esportes ]
  },
  {
    name: "Catedral Metropolitana de Fortaleza",
    description: "Impressionante catedral em estilo gótico-romano.",
    content: "A Catedral Metropolitana é um símbolo de fé encravado no centro histórico. Seus vitrais, arquitetura arrojada e história chamam atenção de todos.",
    address: "Praça da Sé, s/n - Centro, Fortaleza - CE, 60055-150",
    latitude: -3.7247,
    longitude: -38.5244,
    cats: [ :"cultura-e-arte", :lazer ]
  },
  {
    name: "Theatro José de Alencar",
    description: "Teatro histórico e cartão postal com bela estrutura metálica.",
    content: "Um majestoso e centenário teatro que une a arquitetura eclética e ferro fundido escocês, com um jardim incrível desenhado por Burle Marx.",
    address: "R. Liberato Barroso, 525 - Centro, Fortaleza - CE, 60030-160",
    latitude: -3.7274,
    longitude: -38.5287,
    cats: [ :"cultura-e-arte", :lazer ]
  },
  {
    name: "Museu da Fotografia Fortaleza",
    description: "Museu de ponta com um grande e valioso acervo fotográfico.",
    content: "Dono de um dos acervos mais ricos do Brasil, exibe registros de guerras, coberturas marcantes pelo mundo fotográfico, além de valorizar obras de autores nacionais e internacionais em seus 3 andares.",
    address: "Rua Frederico Borges, 545 - Varjota, Fortaleza - CE, 60175-040",
    latitude: -3.7314,
    longitude: -38.4839,
    cats: [ :"cultura-e-arte", :estudos, :lazer ]
  },
  {
    name: "Feirinha da Beira Mar",
    description: "Feira de artesanato mais movimentada com centenas de barracas.",
    content: "Se você busca lembrancinhas de Fortaleza - camisas, rapadura, rendas - este é o local a céu aberto diário e imperdível, localizado no ponto central da Beira Mar.",
    address: "Av. Beira Mar, S/N - Meireles, Fortaleza - CE",
    latitude: -3.7258,
    longitude: -38.4907,
    cats: [ :lazer, :"cultura-e-arte" ]
  },
  {
    name: "Mercado dos Pinhões",
    description: "Mercado gastronômico e cultural em praça tombada.",
    content: "Funcionava antigamente como mercado de carnes e hoje é o point de eventos super famosos, como os sambas ou chorinhos aos finais de semana e comida de rua sofisticada.",
    address: "Praça Visconde de Pelotas, S/N - Centro, Fortaleza - CE, 60010-000",
    latitude: -3.7265,
    longitude: -38.5204,
    cats: [ :bar, :restaurantes, :"cultura-e-arte", :lazer ]
  },
  {
    name: "Passeio Público (Praça dos Mártires)",
    description: "A praça mais antiga e arborizada de Fortaleza.",
    content: "Um local repleto de baobás antigos e coretos, famoso por ser cenário para passeios tranquilos à tarde e por ser roteiro das históricas execuções no século XIX.",
    address: "Praça dos Mártires - Centro, Fortaleza - CE, 60035-130",
    latitude: -3.7212,
    longitude: -38.5262,
    cats: [ :natureza, :"cultura-e-arte", :lazer ]
  },
  {
    name: "Fortaleza de Nossa Senhora da Assunção",
    description: "Forte que deu origem à cidade.",
    content: "Localizada à beira rio e mar, essa fortaleza conta a história das invasões holandesas na formação da cidade e abriga atualmente a 10ª Região Militar. Conserva sua forma de estrela e antigos canhões.",
    address: "Av. Alberto Nepomuceno - Centro, Fortaleza - CE",
    latitude: -3.7196,
    longitude: -38.5245,
    cats: [ :"cultura-e-arte", :estudos ]
  },
  {
    name: "Ponte dos Ingleses",
    description: "Um píer charmoso imerso no mar da Praia de Iracema.",
    content: "Estrutura famosa por suas vigas metálicas antigas adentrando o oceano e sendo palco para fotos épicas e passeios ao final das tardes, vendo a orla da cidade.",
    address: "R. dos Cariris - Praia de Iracema, Fortaleza - CE, 60060-120",
    latitude: -3.7188,
    longitude: -38.5147,
    cats: [ :praia, :lazer ]
  },
  {
    name: "Sabiaguaba",
    description: "Praia rústica e parque natural nos limites de Fortaleza.",
    content: "Na Sabiaguaba você se depara com a junção do encontro do rio com o mar e dunas altíssimas. Aqui encontram-se barracas simples, mas com ostenção nas ostras caranguejos de alto nível.",
    address: "Sabiaguaba, Fortaleza - CE",
    latitude: -3.7744,
    longitude: -38.4357,
    cats: [ :praia, :natureza, :restaurantes ]
  },
  {
    name: "Museu do Ceará",
    description: "Rico acervo e artefatos de memórias sobre a província.",
    content: "Para quem ama história, o museu é um portal dos artefatos paleolíticos até armamentos dos cangaceiros como moedas de libertação, objetos de Padre Cícero, espadas e documentos antigos do Ceará.",
    address: "R. São Paulo, 51 - Centro, Fortaleza - CE, 60030-100",
    latitude: -3.7276,
    longitude: -38.5268,
    cats: [ :"cultura-e-arte", :estudos ]
  },
  {
    name: "Estádio Castelão (Arena Castelão)",
    description: "O maior estádio do Estado e um dos belos pólos esportivos do Brasil.",
    content: "A Arena Castelão já sediou jogos da Copa do Mundo 2014. Revestido de modernidade e grandes eventos e jogos memoráveis entre o Ceará Sporting Club e o Fortaleza Esporte Clube.",
    address: "Av. Alberto Craveiro, 2901 - Castelão, Fortaleza - CE, 60861-211",
    latitude: -3.8073,
    longitude: -38.5224,
    cats: [ :esportes, :lazer ]
  },
  {
    name: "Mercado dos Peixes (Mucuripe)",
    description: "Point ideal para mariscos e peixes frescos de pescadores locais.",
    content: "Aqui você compra camarões, lulas e pescados frescos ao peso e pode pedir imediatamente nas barracas laterais para prepará-los no alho e óleo debaixo do caimento do sol e da brisa do mar.",
    address: "Av. Beira Mar, 3998 - Mucuripe, Fortaleza - CE, 60165-121",
    latitude: -3.7226,
    longitude: -38.4795,
    cats: [ :restaurantes, :praia, :lazer ]
  },
  {
    name: "Espaço Cultural Unifor",
    description: "Polo universitário mantendo artes contemporâneas e exposições rotativas.",
    content: "Em exibição gratuita, obras preciosas são frequentemente recebidas neste local, com um museu belíssimo abrigado em um câmpus enorme em um recanto charmoso da universidade local.",
    address: "Av. Washington Soares, 1321 - Edson Queiroz, Fortaleza - CE",
    latitude: -3.7686,
    longitude: -38.4812,
    cats: [ :"cultura-e-arte", :estudos, :lazer ]
  },
  {
    name: "Jardim Japonês",
    description: "Um pitoresco espaço harmonioso encrustrado na cidade.",
    content: "Idealizado em homenagem à primeira pessoa de imigração japonesa, este cantinho conta com pequenos lagos e uma ponte zen relaxante.",
    address: "Av. Beira Mar, 3958 - Meireles, Fortaleza - CE",
    latitude: -3.7229,
    longitude: -38.4814,
    cats: [ :natureza, :lazer ]
  }
]

places_data.each do |data|
  place = Place.find_or_create_by!(name: data[:name]) do |p|
    p.description = data[:description]
    p.content = data[:content]
    p.address = data[:address]
    p.latitude = data[:latitude]
    p.longitude = data[:longitude]
  end

  # Adiciona categorias que não possuem nesse place ainda
  data[:cats].each do |cat|
    category = categories[cat]
    unless place.categories.include?(category)
      place.categories << category
    end
  end
end

puts "Criados e vinculados #{Place.count} Places."

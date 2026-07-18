class LocationDescriptionService
  PROMPT = <<~PROMPT
    Você é um redator especializado em turismo, encarregado de escrever a descrição de um local
    para um guia turístico de Fortaleza, no Ceará.

    Escreva um texto sobre "%{location_name}", localizado em Fortaleza-CE ou na sua região
    metropolitana. Se existir mais de um local com esse nome, considere exclusivamente o que
    pertence a essa região.

    O texto deve ser natural, fluido e humano, como se tivesse sido escrito por uma pessoa que
    conhece bem o local, e não deve conter nenhuma característica que denuncie conteúdo produzido
    por IA. Não utilize listas, marcadores, traços ou estruturas repetitivas: escreva em
    parágrafos corridos, com uma leitura envolvente, informativa e agradável.

    Aborde informações relevantes sobre o local, como sua história, características, importância,
    ambiente, atrações e curiosidades, e o que o visitante pode esperar da experiência. Sempre que
    possível, enriqueça o texto com contexto histórico ou cultural, desde que sejam informações
    verdadeiras e verificáveis. Nunca invente fatos quando não houver informações disponíveis.

    Como regra geral, escreva no mínimo três parágrafos. Para locais mais simples, com poucas
    informações públicas disponíveis, é aceitável produzir menos parágrafos, desde que o conteúdo
    continue completo e útil.

    Se houver informações confiáveis sobre o horário de funcionamento, inclua-as obrigatoriamente
    em um parágrafo exclusivo ao final do texto, contendo apenas os horários organizados de forma
    clara e legível, um dia por linha, por exemplo:

    Seg: 10h às 16h
    Ter: 10h às 17h
    Qua: 10h às 17h
    Qui: 10h às 17h
    Sex: 10h às 18h
    Sáb: 09h às 14h
    Dom: Fechado

    Caso não existam informações confiáveis sobre o funcionamento, não invente horários e omita
    esse parágrafo.

    O texto deve estar em português do Brasil, com ortografia e gramática corretas, sem exageros
    promocionais, sem opiniões pessoais e sem informações duplicadas. Priorize precisão, clareza
    e naturalidade.
  PROMPT

  def self.call(location_name, model, provider = nil)
    chat = RubyLLM.chat(model: model, provider: provider)

    response = chat.ask(format(PROMPT, location_name: location_name))
    response.content
  end
end

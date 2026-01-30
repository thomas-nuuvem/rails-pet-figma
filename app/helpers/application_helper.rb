module ApplicationHelper
  def brazil_states
    [
      [ "São Paulo", "SP" ],
      [ "Rio de Janeiro", "RJ" ],
      [ "Minas Gerais", "MG" ],
      [ "Paraná", "PR" ],
      [ "Rio Grande do Sul", "RS" ],
      [ "Bahia", "BA" ],
      [ "Santa Catarina", "SC" ],
      [ "Pernambuco", "PE" ],
      [ "Ceará", "CE" ],
      [ "Distrito Federal", "DF" ]
    ]
  end

  def brazil_municipalities
    {
      "SP" => [ "São Paulo", "Campinas", "Santos", "Sorocaba" ],
      "RJ" => [ "Rio de Janeiro", "Niterói", "Petrópolis" ],
      "MG" => [ "Belo Horizonte", "Uberlândia", "Juiz de Fora" ],
      "PR" => [ "Curitiba", "Londrina", "Maringá" ],
      "RS" => [ "Porto Alegre", "Caxias do Sul", "Pelotas" ],
      "BA" => [ "Salvador", "Feira de Santana", "Ilhéus" ],
      "SC" => [ "Florianópolis", "Joinville", "Blumenau" ],
      "PE" => [ "Recife", "Olinda", "Caruaru" ],
      "CE" => [ "Fortaleza", "Juazeiro do Norte", "Sobral" ],
      "DF" => [ "Brasília", "Taguatinga", "Ceilândia" ]
    }
  end

  def brazil_municipalities_json
    brazil_municipalities.to_json
  end

  def animal_type_label(animal_type)
    case animal_type
    when "dog" then "Cachorro"
    when "cat" then "Gato"
    else "Outro"
    end
  end

  def animal_sex_label(sex)
    case sex
    when "male" then "Macho"
    when "female" then "Fêmea"
    else ""
    end
  end

  def contact_label(platform)
    case platform
    when "whatsapp" then "WhatsApp"
    when "instagram" then "Instagram"
    when "facebook" then "Facebook"
    else platform.to_s
    end
  end

  def contact_url(platform, value)
    case platform
    when "whatsapp"
      "https://wa.me/#{value}"
    when "instagram"
      "https://instagram.com/#{value}"
    when "facebook"
      "https://facebook.com/#{value}"
    else
      "#"
    end
  end
end

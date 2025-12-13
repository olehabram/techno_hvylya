class NovaPoshtaService
  CITY_DATA = [
    { ref: "kyiv", name: "Київ" },
    { ref: "kharkiv", name: "Харків" },
    { ref: "lviv", name: "Львів" },
    { ref: "dnipro", name: "Дніпро" },
    { ref: "odesa", name: "Одеса" }
  ].freeze

  def cities(query = nil)
    return CITY_DATA if query.blank?

    CITY_DATA.select { |city| city[:name].downcase.include?(query.to_s.downcase) }
  end

  def warehouses(city_ref)
    warehouses_data[city_ref.to_s] || []
  end

  private

  def warehouses_data
    {
      "kyiv" => [
        { ref: "kyiv-1", name: "Відділення №1, вул. Хрещатик, 1" },
        { ref: "kyiv-2", name: "Відділення №2, вул. Січових Стрільців, 10" }
      ],
      "kharkiv" => [
        { ref: "kharkiv-1", name: "Відділення №1, пр-т Науки, 15" },
        { ref: "kharkiv-2", name: "Відділення №2, вул. Пушкінська, 25" }
      ],
      "lviv" => [
        { ref: "lviv-1", name: "Відділення №1, пл. Ринок, 3" },
        { ref: "lviv-2", name: "Відділення №2, вул. Зелена, 50" }
      ],
      "dnipro" => [
        { ref: "dnipro-1", name: "Відділення №1, пр-т Дмитра Яворницького, 12" }
      ],
      "odesa" => [
        { ref: "odesa-1", name: "Відділення №1, вул. Дерибасівська, 5" }
      ]
    }
  end
end

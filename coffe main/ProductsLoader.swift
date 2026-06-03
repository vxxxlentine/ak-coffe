import Foundation

func loadProducts() -> [Product] {

    guard let url = Bundle.main.url(
        forResource: "products",
        withExtension: "json"
    ) else {
        print("Файл products.json не найден")
        return []
    }

    print("Файл найден:", url)

    do {
        let data = try Data(contentsOf: url)

        let products = try JSONDecoder().decode(
            [Product].self,
            from: data
        )

        print("Загружено товаров:", products.count)

        return products

    } catch {
        print("Ошибка декодирования:", error)
        return []
    }
}

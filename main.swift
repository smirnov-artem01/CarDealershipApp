//  CarDealership - Учебный проект для стажировки
//  Демонстрация навыков Swift: протоколы, ООП, расширения
//  Автор: [Твое Имя]

import Foundation

// MARK: - ПРОТОКОЛЫ
// Базовый протокол автомобиля
protocol Car {
    var model: String { get }
    var color: String { get }
    var buildDate: Date { get }
    var price: Double { get set }
    var accessories: [String] { get set }
    var isServiced: Bool { get set }
}

// Протокол дилерского центра
protocol Dealership {
    var name: String { get }
    var showroomCapacity: Int { get }
    var stockCars: [Car] { get set }
    var showroomCars: [Car] { get set }
    var cars: [Car] { get }
    
    func offerAccessories(_ accessories: [String])
    func presaleService(_ car: Car)
    func addToShowroom(_ car: Car)
    func sellCar(_ car: Car)
    func orderCar()
}

// MARK: - МОДЕЛИ АВТОМОБИЛЕЙ (Структуры)
struct BMW: Car {
    let model: String
    let color: String
    let buildDate: Date
    var price: Double
    var accessories: [String]
    var isServiced: Bool
}

struct Honda: Car {
    let model: String
    let color: String
    let buildDate: Date
    var price: Double
    var accessories: [String]
    var isServiced: Bool
}

struct Audi: Car {
    let model: String
    let color: String
    let buildDate: Date
    var price: Double
    var accessories: [String]
    var isServiced: Bool
}

struct Lexus: Car {
    let model: String
    let color: String
    let buildDate: Date
    var price: Double
    var accessories: [String]
    var isServiced: Bool
}

struct Volvo: Car {
    let model: String
    let color: String
    let buildDate: Date
    var price: Double
    var accessories: [String]
    var isServiced: Bool
}

// MARK: - ДИЛЕРСКИЕ ЦЕНТРЫ (Классы)
// BMW Дилер
class BMWDealership: Dealership {
    let name = "BMW"
    let showroomCapacity: Int = 5
    var stockCars: [Car] = []
    var showroomCars: [Car] = []
    
    var cars: [Car] {
        return stockCars + showroomCars
    }
    
    func offerAccessories(_ accessories: [String]) {
        print("🛞 \(name) предлагает аксессуары: \(accessories.joined(separator: ", "))")
    }
    
    func presaleService(_ car: Car) {
        print("🔧 \(name) провел предпродажную подготовку для \(car.model)")
    }
    
    func addToShowroom(_ car: Car) {
        if showroomCars.count < showroomCapacity {
            if let index = stockCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
                stockCars.remove(at: index)
                presaleService(car)
                showroomCars.append(car)
                print("🚘 \(name) перегнал \(car.model) в автосалон")
            }
        } else {
            print("⚠️ \(name): автосалон переполнен")
        }
    }
    
    func sellCar(_ car: Car) {
        if let index = showroomCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
            showroomCars.remove(at: index)
            print("💰 \(name) продал автомобиль \(car.model)")
            if car.accessories.isEmpty {
                offerAccessories(["тонировка", "сигнализация", "спортивные диски"])
            }
        }
    }
    
    func orderCar() {
        let models = ["X3", "X5", "X7", "M3", "M5"]
        let colors = ["Черный", "Белый", "Синий", "Серый"]
        let randomModel = models.randomElement() ?? "X5"
        let randomColor = colors.randomElement() ?? "Черный"
        let randomPrice = Double.random(in: 5_000_000...12_000_000)
        
        let newCar = BMW(
            model: randomModel,
            color: randomColor,
            buildDate: Date(),
            price: randomPrice,
            accessories: [],
            isServiced: false
        )
        stockCars.append(newCar)
        print("🏭 \(name) заказал с завода: \(randomModel) (\(randomColor))")
    }
}

// Honda Дилер
class HondaDealership: Dealership {
    let name = "Honda"
    let showroomCapacity: Int = 5
    var stockCars: [Car] = []
    var showroomCars: [Car] = []
    
    var cars: [Car] {
        return stockCars + showroomCars
    }
    
    func offerAccessories(_ accessories: [String]) {
        print("🛞 \(name) предлагает аксессуары: \(accessories.joined(separator: ", "))")
    }
    
    func presaleService(_ car: Car) {
        print("🔧 \(name) провел предпродажную подготовку для \(car.model)")
    }
    
    func addToShowroom(_ car: Car) {
        if showroomCars.count < showroomCapacity {
            if let index = stockCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
                stockCars.remove(at: index)
                presaleService(car)
                showroomCars.append(car)
                print("🚘 \(name) перегнал \(car.model) в автосалон")
            }
        } else {
            print("⚠️ \(name): автосалон переполнен")
        }
    }
    
    func sellCar(_ car: Car) {
        if let index = showroomCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
            showroomCars.remove(at: index)
            print("💰 \(name) продал автомобиль \(car.model)")
            if car.accessories.isEmpty {
                offerAccessories(["тонировка", "сигнализация", "спортивные диски"])
            }
        }
    }
    
    func orderCar() {
        let models = ["Civic", "Accord", "CR-V", "HR-V", "Pilot"]
        let colors = ["Белый", "Красный", "Серый", "Синий", "Черный"]
        let randomModel = models.randomElement() ?? "Civic"
        let randomColor = colors.randomElement() ?? "Белый"
        let randomPrice = Double.random(in: 2_000_000...6_000_000)
        
        let newCar = Honda(
            model: randomModel,
            color: randomColor,
            buildDate: Date(),
            price: randomPrice,
            accessories: [],
            isServiced: false
        )
        stockCars.append(newCar)
        print("🏭 \(name) заказал с завода: \(randomModel) (\(randomColor))")
    }
}

// Audi Дилер
class AudiDealership: Dealership {
    let name = "Audi"
    let showroomCapacity: Int = 5
    var stockCars: [Car] = []
    var showroomCars: [Car] = []
    
    var cars: [Car] {
        return stockCars + showroomCars
    }
    
    func offerAccessories(_ accessories: [String]) {
        print("🛞 \(name) предлагает аксессуары: \(accessories.joined(separator: ", "))")
    }
    
    func presaleService(_ car: Car) {
        print("🔧 \(name) провел предпродажную подготовку для \(car.model)")
    }
    
    func addToShowroom(_ car: Car) {
        if showroomCars.count < showroomCapacity {
            if let index = stockCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
                stockCars.remove(at: index)
                presaleService(car)
                showroomCars.append(car)
                print("🚘 \(name) перегнал \(car.model) в автосалон")
            }
        } else {
            print("⚠️ \(name): автосалон переполнен")
        }
    }
    
    func sellCar(_ car: Car) {
        if let index = showroomCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
            showroomCars.remove(at: index)
            print("💰 \(name) продал автомобиль \(car.model)")
            if car.accessories.isEmpty {
                offerAccessories(["тонировка", "сигнализация", "спортивные диски"])
            }
        }
    }
    
    func orderCar() {
        let models = ["A3", "A4", "A6", "A8", "Q5", "Q7", "Q8", "e-tron"]
        let colors = ["Серый", "Черный", "Белый", "Синий", "Красный"]
        let randomModel = models.randomElement() ?? "A4"
        let randomColor = colors.randomElement() ?? "Серый"
        let randomPrice = Double.random(in: 3_000_000...10_000_000)
        
        let newCar = Audi(
            model: randomModel,
            color: randomColor,
            buildDate: Date(),
            price: randomPrice,
            accessories: [],
            isServiced: false
        )
        stockCars.append(newCar)
        print("🏭 \(name) заказал с завода: \(randomModel) (\(randomColor))")
    }
}

// Lexus Дилер
class LexusDealership: Dealership {
    let name = "Lexus"
    let showroomCapacity: Int = 5
    var stockCars: [Car] = []
    var showroomCars: [Car] = []
    
    var cars: [Car] {
        return stockCars + showroomCars
    }
    
    func offerAccessories(_ accessories: [String]) {
        print("🛞 \(name) предлагает аксессуары: \(accessories.joined(separator: ", "))")
    }
    
    func presaleService(_ car: Car) {
        print("🔧 \(name) провел предпродажную подготовку для \(car.model)")
    }
    
    func addToShowroom(_ car: Car) {
        if showroomCars.count < showroomCapacity {
            if let index = stockCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
                stockCars.remove(at: index)
                presaleService(car)
                showroomCars.append(car)
                print("🚘 \(name) перегнал \(car.model) в автосалон")
            }
        } else {
            print("⚠️ \(name): автосалон переполнен")
        }
    }
    
    func sellCar(_ car: Car) {
        if let index = showroomCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
            showroomCars.remove(at: index)
            print("💰 \(name) продал автомобиль \(car.model)")
            if car.accessories.isEmpty {
                offerAccessories(["тонировка", "сигнализация", "спортивные диски"])
            }
        }
    }
    
    func orderCar() {
        let models = ["ES", "RX", "LX", "NX", "UX", "GX"]
        let colors = ["Белый", "Черный", "Серебристый", "Красный", "Синий"]
        let randomModel = models.randomElement() ?? "RX"
        let randomColor = colors.randomElement() ?? "Белый"
        let randomPrice = Double.random(in: 4_000_000...12_000_000)
        
        let newCar = Lexus(
            model: randomModel,
            color: randomColor,
            buildDate: Date(),
            price: randomPrice,
            accessories: [],
            isServiced: false
        )
        stockCars.append(newCar)
        print("🏭 \(name) заказал с завода: \(randomModel) (\(randomColor))")
    }
}

// Volvo Дилер
class VolvoDealership: Dealership {
    let name = "Volvo"
    let showroomCapacity: Int = 5
    var stockCars: [Car] = []
    var showroomCars: [Car] = []
    
    var cars: [Car] {
        return stockCars + showroomCars
    }
    
    func offerAccessories(_ accessories: [String]) {
        print("🛞 \(name) предлагает аксессуары: \(accessories.joined(separator: ", "))")
    }
    
    func presaleService(_ car: Car) {
        print("🔧 \(name) провел предпродажную подготовку для \(car.model)")
    }
    
    func addToShowroom(_ car: Car) {
        if showroomCars.count < showroomCapacity {
            if let index = stockCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
                stockCars.remove(at: index)
                presaleService(car)
                showroomCars.append(car)
                print("🚘 \(name) перегнал \(car.model) в автосалон")
            }
        } else {
            print("⚠️ \(name): автосалон переполнен")
        }
    }
    
    func sellCar(_ car: Car) {
        if let index = showroomCars.firstIndex(where: { $0.model == car.model && $0.color == car.color }) {
            showroomCars.remove(at: index)
            print("💰 \(name) продал автомобиль \(car.model)")
            if car.accessories.isEmpty {
                offerAccessories(["тонировка", "сигнализация", "спортивные диски"])
            }
        }
    }
    
    func orderCar() {
        let models = ["S60", "S90", "V60", "V90", "XC40", "XC60", "XC90"]
        let colors = ["Синий", "Черный", "Серый", "Белый", "Красный"]
        let randomModel = models.randomElement() ?? "XC60"
        let randomColor = colors.randomElement() ?? "Синий"
        let randomPrice = Double.random(in: 3_000_000...9_000_000)
        
        let newCar = Volvo(
            model: randomModel,
            color: randomColor,
            buildDate: Date(),
            price: randomPrice,
            accessories: [],
            isServiced: false
        )
        stockCars.append(newCar)
        print("🏭 \(name) заказал с завода: \(randomModel) (\(randomColor))")
    }
}

// MARK: - РАСШИРЕНИЯ
extension Car {
    // Добавление аварийного набора
    mutating func addEmergencyPack() {
        accessories.append("аптечка")
        accessories.append("огнетушитель")
        accessories.append("знак аварийной остановки")
        print("🆘 Добавлен аварийный набор для \(model)")
    }
    
    // Специальное предложение для прошлогодних моделей
    mutating func makeSpecialOffer() {
        let calendar = Calendar.current
        let buildYear = calendar.component(.year, from: buildDate)
        let currentYear = calendar.component(.year, from: Date())
        
        if buildYear < currentYear {
            price = price * 0.85 // Скидка 15%
            addEmergencyPack()
            print("🏷️ Специальное предложение! Цена снижена до \(Int(price)) руб.")
        }
    }
}

// MARK: - ИНИЦИАЛИЗАЦИЯ И ТЕСТИРОВАНИЕ
print("═══════════════════════════════════════════")
print("   🚗 СИСТЕМА УПРАВЛЕНИЯ АВТОСАЛОНАМИ")
print("═══════════════════════════════════════════\n")

// Создаем дилерские центры
let bmwDealer = BMWDealership()
let hondaDealer = HondaDealership()
let audiDealer = AudiDealership()
let lexusDealer = LexusDealership()
let volvoDealer = VolvoDealership()

// Добавляем конкретные машины
print("📦 ИНИЦИАЛИЗАЦИЯ АВТОПАРКА")
print("────────────────────────────")

// BMW
bmwDealer.stockCars.append(BMW(
    model: "X5",
    color: "Черный",
    buildDate: Date(),
    price: 8_000_000,
    accessories: [],
    isServiced: false
))
bmwDealer.stockCars.append(BMW(
    model: "M5",
    color: "Синий",
    buildDate: Date(),
    price: 10_000_000,
    accessories: ["тонировка"],
    isServiced: false
))
print("✅ BMW: X5 (Черный), M5 (Синий)")

// Honda
hondaDealer.showroomCars.append(Honda(
    model: "Civic",
    color: "Красный",
    buildDate: Date(),
    price: 2_500_000,
    accessories: [],
    isServiced: true
))
hondaDealer.stockCars.append(Honda(
    model: "Accord",
    color: "Белый",
    buildDate: Date(),
    price: 3_500_000,
    accessories: ["сигнализация"],
    isServiced: false
))
print("✅ Honda: Civic (Красный), Accord (Белый)")

// Audi
audiDealer.showroomCars.append(Audi(
    model: "A6",
    color: "Серый",
    buildDate: Date(),
    price: 5_000_000,
    accessories: [],
    isServiced: true
))
audiDealer.stockCars.append(Audi(
    model: "Q7",
    color: "Черный",
    buildDate: Date(),
    price: 7_000_000,
    accessories: ["спортивные диски"],
    isServiced: false
))
print("✅ Audi: A6 (Серый), Q7 (Черный)")

// Lexus
lexusDealer.showroomCars.append(Lexus(
    model: "RX",
    color: "Белый",
    buildDate: Date(),
    price: 6_500_000,
    accessories: ["тонировка", "сигнализация"],
    isServiced: true
))
lexusDealer.stockCars.append(Lexus(
    model: "NX",
    color: "Черный",
    buildDate: Date(),
    price: 4_800_000,
    accessories: [],
    isServiced: false
))
print("✅ Lexus: RX (Белый), NX (Черный)")

// Volvo
volvoDealer.showroomCars.append(Volvo(
    model: "XC90",
    color: "Синий",
    buildDate: Date(),
    price: 5_500_000,
    accessories: [],
    isServiced: true
))
volvoDealer.stockCars.append(Volvo(
    model: "S90",
    color: "Белый",
    buildDate: Date(),
    price: 4_800_000,
    accessories: [],
    isServiced: false
))
print("✅ Volvo: XC90 (Синий), S90 (Белый)\n")

// Тестируем заказ новых автомобилей
print("🏭 ЗАКАЗ НОВЫХ АВТОМОБИЛЕЙ С ЗАВОДА")
print("──────────────────────────────────")
bmwDealer.orderCar()
hondaDealer.orderCar()
audiDealer.orderCar()
lexusDealer.orderCar()
volvoDealer.orderCar()
print("")

// Собираем все дилерские центры в массив
let dealerships: [Dealership] = [bmwDealer, hondaDealer, audiDealer, lexusDealer, volvoDealer]

// Выводим слоганы
print("🎯 СЛОГАНЫ ДИЛЕРСКИХ ЦЕНТРОВ")
print("────────────────────────────")
for dealer in dealerships {
    switch dealer.name {
    case "BMW":
        print("🚗 BMW: С удовольствием за рулем (Freude am Fahren)")
    case "Honda":
        print("🚙 Honda: Сила мечты (The Power of Dreams)")
    case "Audi":
        print("🏎️ Audi: Превосходство технологий (Vorsprung durch Technik)")
    case "Lexus":
        print("✨ Lexus: Бесконечное стремление к совершенству")
    case "Volvo":
        print("🛡️ Volvo: Для жизни (For Life)")
    default:
        print("\(dealer.name): Слоган не найден")
    }
}
print("")

// Тестируем перемещение машин из склада в салон
print("🔄 ПЕРЕМЕЩЕНИЕ АВТОМОБИЛЕЙ В САЛОН")
print("──────────────────────────────────")
if let bmwToMove = bmwDealer.stockCars.first {
    bmwDealer.addToShowroom(bmwToMove)
}
print("")

// Тестируем продажу
print("💰 ПРОДАЖА АВТОМОБИЛЕЙ")
print("────────────────────")
if let hondaToSell = hondaDealer.showroomCars.first {
    hondaDealer.sellCar(hondaToSell)
}
print("")

// Тестируем специальное предложение
print("🏷️ СПЕЦИАЛЬНЫЕ ПРЕДЛОЖЕНИЯ")
print("────────────────────────")
var oldCar = BMW(
    model: "X3",
    color: "Серый",
    buildDate: Calendar.current.date(byAdding: .year, value: -1, to: Date())!,
    price: 4_500_000,
    accessories: [],
    isServiced: true
)
print("📅 Автомобиль прошлого года: X3 (Серый), цена: \(Int(oldCar.price)) руб.")
oldCar.makeSpecialOffer()
print("")

// Итоговая статистика
print("═══════════════════════════════════════════")
print("📊 ИТОГОВАЯ СТАТИСТИКА")
print("═══════════════════════════════════════════")
for dealer in dealerships {
    print("\(dealer.name):")
    print("  📦 На складе: \(dealer.stockCars.count) авто")
    print("  🏢 В салоне: \(dealer.showroomCars.count) авто")
    print("  💵 Средняя цена: ~\(dealer.cars.reduce(0) { $0 + $1.price } / Double(max(1, dealer.cars.count))) руб.")
}
print("\n✅ Программа завершена успешно!")

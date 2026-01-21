import UIKit

//MARK: - Создать объект “Школа” со свойствами: массив учеников, название школы, адрес (адрес -
//новый объект с координатами x, y, street name) и директор (у директора новые поля:
//experience, рейтинг. Директор наследуется от класса Person (name:surname:age)).

class Person {
    var name: String
    var surname: String
    var age: Int
    
    init(name: String, surname: String, age: Int) {
        self.name = name
        self.surname = surname
        self.age = age
    }
}

//Написать метод для школы, который выводит информацию о школе.

class School {
    var children: [String]
    let nameSchool: String
    
    init(children: [String], nameSchool: String) {
        self.children = children
        self.nameSchool = nameSchool
    }
    
    func infoAboutSchool() {
        print("Name school is  - \(nameSchool), in school studies \(children.count) students")
      }
    }


class Director: Person {
    var experience: Int
    var rating: Int
    
    init(name: String, surname: String, age: Int, experience: Int, rating: Int) {
        self.experience = experience
        self.rating = rating
        super.init(name: name, surname: surname, age: age)
    }
}

struct Adress {
    var coordinates: (x: Double, y: Double)
    var streetName: String
    
}

////MARK: - У ученика хранить имя, фамилию, номер класса, кортеж “название предмета - оценка”
//    . Ученик наследуется от Person.
//
//    У ученика сделать конструктор со всеми параметрами, добавить дефолтные значения к
//    некоторым из них.
//
//    Написать метод для ученика, выводящий информацию о студенте в формате
//    “Фамилия Имя (Класс)
//    предмет: оценка
//    предмет: оценка”

class Student: Person {
    var classNumber: Int
    var grades: [String: Int]
    
    init(name: String, surname: String, age: Int, classNumber: Int, grades: [String: Int]) {
        self.classNumber = classNumber
        self.grades = grades
        super.init(name: name, surname: surname, age: age)
    }
    
    func infoStudent() {
        print("\(name) \(surname) number off class is -  \(classNumber)")
        for(subject, value) in grades {
            print("by subject - \(subject) : grade is - \(value)")
        }
    }
}

let info = Student(name: "Michael", surname: "Jordan", age: 20, classNumber: 10, grades: ["Biology" : 9])
let infoAboutSchool = School(children: ["Michael Jordan", "Jhon Stocton", "Charles Barkley"], nameSchool: "NBA")
print(info.infoStudent())
print(infoAboutSchool.infoAboutSchool())

// MARK: ЗАДАНИЕ 1: Структура Product (Продукт)

// Создайте структуру для хранения информации о продукте
// Требования:
// - Свойства: name (название), calories (калории на 100г), weight (вес в граммах)
// - Метод: totalCalories() -> Double (возвращает калории с учетом веса)
// - Метод: info() -> String (возвращает строку "X: Y калорий")

struct Product {
    let name: String
    let calories: Double
    let weight: Int
    
    
    func totalCalories() -> Double {
        return calories * Double(weight) / 100
        
    }
    
    func info() -> String {
        let total = totalCalories()
        return "\(name): \(total) калорий "
    }
    
}

let apple = Product(name: "Яблоко", calories: 52, weight: 150)
let cakes = Product(name: "Торт", calories: 290.5, weight: 400)

print(apple.totalCalories())
print(apple.info())

print(cakes.totalCalories())
print(cakes.info())

// MARK: ЗАДАНИЕ 2: Класс Meal (Прием пищи)

// Создайте класс для приема пищи (завтрак, обед, ужин)
// Требования:
// - Свойства: name (название приема), products (массив Product)
// - Методы:
//   1. addProduct(_ product: Product) - добавляет продукт
//   2. removeProduct(at index: Int) - удаляет продукт по индексу
//   3. totalMealCalories() -> Double - сумма калорий всех продуктов
//   4. showMeal() - выводит информацию о приеме пищи

class Meal {
    let name: String
    var products: [Product] = []
    
    init(name: String) {
        self.name = name
    }
    
    func addProduct(_ product: Product) {
        products.append(product)
    }
    
    func removeProduct(at index: Int) {
        products.remove(at: 1)
    }
    
    func totalMealCalories() -> Double {
        return products.reduce(0.0) { $0 + $1.totalCalories() }
    }
    func showMeal() -> String {
        let total = totalMealCalories()
       return "Они сожрали на  \(name) - \(total) калорий"
    }
}

let dinner = Meal(name: "Ночной жор")
dinner.addProduct(cakes)
dinner.addProduct(Product(name: "Колбаса", calories: 1000, weight: 2000))
print(dinner.totalMealCalories())
print(dinner.name)
print(dinner.showMeal())


import MyMacros
import Foundation
import Observation

class Person {}

//extension Person {
//    var name: String {
//        set {
//            objc_setAssociatedObject(self, &name, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
//        }
//    }
//}

//let (value, expression) = #stringify(1 + 2)

//@MonitoredModel
//struct PersonModel {
//    @customKey("ID", customDecode: { $0 })
//    let id: String
    
//    @customKey(["person.age", "info.age"])
//    let age: Int = 0
//    
//    @customKey("person.age")
//    let score: Int = 0
//    
//    let name: String?
//}

//@getterMembers
//@objcMembers
//struct MyModel {
//    let id: String
//    
//    let score: Int = { 0 }()
//    
//    let age: Int?
//    
//    private let type: String
//}


//@propertyWrapper
//struct Wrapper<V> {
//    var wrappedValue: V
//}

//struct Person {
//    @Wrapper
//    var age: Int
    
//    private let _age: Wrapper<Int>
//    
//    var age: Int {
//        get {
//            _age.wrappedValue
//        }
//        set {
//            _age.wrappedValue = newValue
//        }
//    }
//}

//@MonitoredDecoder
//struct MyModel {
//    @CoreKey
//    let id: String
//    
//    @key<String>(default: "hello")
//    let name: String
//    
//    init() {
//        id = try decoder.unsafelyDeocde("id")
//        name = decoder.decode("name", default: "hello")
//    }
//}

//struct Person {
//    var name: String
//    
//    var age: Int {
//        100
//    }
//}

//@errorType
//struct Person {
//    @getter
//    var name: String
//}
//class Person {
//    private var _storage: [String: Any] = [:]
//    
//    @storageBacked
//    var name: String?
//}
//
//let me = Person()
//me.name = "tom"
//print(me.name)

//let a = 1
//let b = 2
//let (result, expression) = #stringify(a + b)
// (3, "a + b")



//
//print("The value \(result) was produced by the code \"\(code)\"")
//
//    
//let str = #stringConnect("hello", "world", #anotherStringConnect("hello", "macro"))
//print(str)
//

//@propertyWrapper
//struct Wrapper<V> {
//    var wrappedValue: V
//}

//@getterMembers
//struct Person {
//    var age: Int
//    let name: String
//    var weight: Double
//}
//
//let me = Person(age: 100, name: "Tom", weight: 99.3)
//_ = me.getAge()
//_ = me.getName()
//_ = me.getWeight()

//func test() {
//    #myError("you cannot do this")
//    struct Person {
//        func run() {
//            #myError("something error")
//        }
//    }
//}

//
//@MonitoredModel(db: "zhihu-parse-error", maintainer: "caishilin")
//struct Person {
//    
//    @KeyField(["ID", "Id", "id"])
//    let id: String
//    
//    @Field("nickName")
//    let name: String
//    
//    let age: Int
//    
//    @Field("description", default: "default description")
//    let desc: String
//}


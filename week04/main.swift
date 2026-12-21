// week04: 構造体とクラス
// このプログラムは、名前と点数のような「いくつかの値」を1つにまとめて扱う書き方を練習します。
//
// 使い方
//   1. week04 のプロジェクト Swift_week04 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - ここから下に、授業で打つコードを足していきます
//Step1:
let record = (name: "電子太郎", score: 82)
print(record.name)
print(record.score)

//Step2
struct Student {
    var name: String
    var score: Int
}

//Step3
let taro = Student(name: "電子太郎", score: 82)
print("\(taro.name)は \(taro.score) 点です")

//Step4
let students = [
    Student(name: "電子花子", score: 55),
    Student(name: "山田一郎", score: 91),
]
print(type (of: students))

for student in students {
    print("\(student.name)は \(student.score) 点です")
}

//練習１：
struct Subject {
    var title: String
    var hours: Int
}
let grammar = Subject(title: "Swift", hours: 120)
print(grammar.title)   // Swift

//練習2：
struct Item {
    var name: String
    var price: Int
}
let pen = Item(name: "ボールペン", price: 120)
print("\(pen.name)は \(pen.price) 円です")   // ボールペンは 120 円です


//練習３：
struct Book {
    var title: String
    var pages: Int
}
let book = Book(title: "Swift入門", pages: 320)
print("\(book.title)は \(book.pages) ページです")   // Swift入門は 320 ページです


//見ないで書く(struct)
//struct Student {
//var name: String
//var score : Int
//}
//let taro = Student(name:”電子太郎”, score: 82)
//print(“\(taro.name)は\(taro.score)点です”)


//class Card {
//    var name: String
//    var score: Int
//    init(name: String, score: Int) {
//        self.name = name
//        self.score = score
//    }
//}
//let card = Card(name: "電子太郎", score: 82)
//print("\(card.name)は \(card.score) 点です")   // 電子太郎は 82 点です


//Step1
var jiro = Student(name: "電子次郎", score: 58)
jiro.score = 72
print(jiro.score)      //72

//Step2
let before = Student(name: "電子花子", score: 55)
var after = before
after.score = 75
print(before.score)        //55
print(after.score)        //75

//練習part1
struct Drink {
    var name: String
    var price: Int
}
var tea = Drink(name: "お茶", price: 150)
tea.price = 120
print(tea.price)   // 120


//練習２
let coffee = Drink(name: "コーヒー", price: 200)
var iceCoffee = coffee
iceCoffee.name = "アイスコーヒー"
print(coffee.name)   // コーヒー
print(iceCoffee.name)   // アイスコーヒー

//Step3(classを学習）
class Card {
    var name: String
    var score: Int
    init(name: String, score: Int) {
        self.name = name
        self.score = score
    }
}


//step4　今日の着地点
let card = Card(name: "電子太郎", score: 82)     //インスタンス作成
print("\(card.name)は \(card.score) 点です")     //電子太郎は82点です


//step5
let sameCard = card
sameCard.score = 90
print(card.score)           //90


//練習part2
class Room {
    var name: String
    var seats: Int
    init(name: String, seats: Int) {
        self.name = name
        self.seats = seats
    }
}
let room = Room(name: "301教室", seats: 40)
let sameRoom = room
sameRoom.seats = 42
print(room.seats)     // 42


//練習４
class Club {
    var name: String
    var members: Int

    init(name: String, members: Int) {
        self.name = name
        self.members = members
    }
}
let club = Club(name: "軽音部", members: 12)
print("\(club.name)は \(club.members) 人です")

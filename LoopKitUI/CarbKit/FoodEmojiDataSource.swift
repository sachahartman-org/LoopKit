//
//  FoodEmojiDataSource.swift
//  LoopKit
//
//  Copyright © 2017 LoopKit Authors. All rights reserved.
//

public func CarbAbsorptionInputController() -> EmojiInputController {
    return EmojiInputController.instance(withEmojis: FoodEmojiDataSource())
}


final class FoodEmojiDataSource: EmojiDataSource {
    private static let fast: [String] = {
        var fast = [
            "🍭", // lollipop
            "🧃", // juice box
            "🥤", // to-go cup
            "🍬", // sweets
            "🍯", // honey pot
            "🍇", // grapes
            "🫐", // blueberries
            "🍈", // melon
            "🍉", // watermelon
            "🍊", // tangerine
            "🍋", // lemon
            "🍌", // banana
            "🍍", // pineapple
            "🍎", // red apple
            "🍏", // green apple
            "🍐", // pear
            "🍑", // peach
            "🍒", // cherries
            "🍓", // strawberry
            "🥝", // kiwi
            "🥭", // mango
            "🍿", // popcorn
            "🍘", // rice cracker
            "🍡", // dango
            "🍦", // soft ice cream
            "🍧", // shaved ice
            "🎂", // birthday cake
            "☕️", // hot beverage
            "🫖" // teapot
            "🧋", // bubble tea
        ]

        return fast
    }()

    private static let medium: [String] = {
        var medium = [
            "🌮", // taco
            "🌯", // burrito
            "🍟", // french fries
            "🍳", // cooking
            "🥚", // egg
            "🐟", // fish
            "🍲", // pot of food
            "🥘", // pan of food
            "🍝", // spaghetti
            "🍱", // bento box
            "🍛", // curry and rice
            "🍜", // steaming bowl
            "🍠", // roasted sweet potato
            "🍤", // fried shrimp
            "🦪", // oyster
            "🍥", // fish cake with swirl design
            "🥪", // sandwich
            "🥙", // pitta sandwich
            "🧆", // falafel
            "🫔", // tamale
            "🥫", // tinned food
            "🍵", // teacup without handle
            "🥟", // dumpling
            "🥡", // takeout box
            "🍢", // oden
            "🍣", // sushi
            "🍅", // tomato
            "🥔", // potato
            "🥕", // carrot
            "🌽", // ear of corn
            "🌶", // chilli pepper
            "🫑", // pepper
            "🧅", // onion
            "🧄", // garlic
            "🥒", // cucumber
            "🥗", // green salad
            "🫒", // olive
            "🥬", // leafy greens
            "🥑", // avocado
            "🍄‍🟫", // brown mushroom
            "🥦", // broccoli
            "🫛", // pea pod
            "🍆", // aubergine
            "🫜", // root vegetable
            "🫚", // ginger root
            "🫘", // beans
            "🥥", // coconut
            "🍞", // bread
            "🥐", // croissant
            "🥖", // baguette
            "🥯", // bagel
            "🫓", // flatbread
            "🥨", // pretzel
            "🥞", // pancakes
            "🧇", // waffle
            "🍙", // rice ball
            "🍚", // cooked rice
            "🍼", // baby bottle
            "🥛", // glass of milk
            "🧀", // cheese wedge
            "🍮", // custard
            "🥧", // pie
            "🍨", // ice cream
            "🍩", // doughnut
            "🍪", // cookie
            "🧁", // cupcake
            "🥮", // moon cake
            "🍰", // shortcake
            "🍫", // chocolate bar
       ]

        return medium
    }()

    private static let slow: [String] = {
        var slow = [
            "🍕", // pizza
            "🥜", // peanuts
            "🌰", // chestnut
            "🥠", // fortune cookie
            "🫕", // fondue
            "🍖", // meat on bone
            "🍗", // poultry leg
            "🥓", // bacon
            "🍔", // hamburger
            "🌭", // hot dog
            "🥩", // steak
            "🧈", // butter
            "🦴", // bone
        ]

        return slow
    }()

    private static let other: [String] = {
        var other = [
            "🍶", // sake bottle and cup
            "🍾", // bottle with popping cork
            "🍷", // wine glass
            "🍸", // cocktail glass
            "🍺", // beer mug
            "🍻", // clinking beer mugs
            "🥂", // clinking glasses
            "🥃", // tumbler glass
            "🍹", // tropical drink
            "🧉", // maté
            "🫗", // pouring liquid
            "🥣", // bowl with spoon
            "🥤", // cup with straw
            "🥢", // chopsticks
            "🍴", // fork and knife
            "🍽", // fork and knife with plate
            "🥄", // spoon
            "🫙", // jar
            "🧊", // ice
            "🧂", // salt
            "1️⃣", "2️⃣", "3️⃣", "4️⃣", "5️⃣",
            "6️⃣", "7️⃣", "8️⃣", "9️⃣", "🔟"
        ]

        return other
    }()

    let sections: [EmojiSection]

    init() {
        sections = [
            EmojiSection(
                title: LocalizedString("Fast", comment: "Section title for fast absorbing food"),
                items: type(of: self).fast,
                indexSymbol: " 🍭 "
            ),
            EmojiSection(
                title: LocalizedString("Medium", comment: "Section title for medium absorbing food"),
                items: type(of: self).medium,
                indexSymbol: "🌮"
            ),
            EmojiSection(
                title: LocalizedString("Slow", comment: "Section title for slow absorbing food"),
                items: type(of: self).slow,
                indexSymbol: "🍕"
            ),
            EmojiSection(
                title: LocalizedString("Other", comment: "Section title for no-carb food"),
                items: type(of: self).other,
                indexSymbol: "🍽️"
            )
        ]
    }
}

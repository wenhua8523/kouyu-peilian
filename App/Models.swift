import Foundation

struct WordItem: Identifiable {
    let id: String
    let word: String
    let phonetic: String
    let meaning: String
    let example: String
    let exampleCN: String
    let tip: String
}

struct SentenceItem: Identifiable {
    let id: String
    let english: String
    let chinese: String
}

struct DialogueTurn: Identifiable {
    let id: String
    let prompt: String
    let promptCN: String
    let hint: String
    let keywords: [String]
    let goodReply: String
}

struct Scene: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let symbol: String
    let colorName: String
    let sentences: [SentenceItem]
    let dialogue: [DialogueTurn]
}

enum CourseData {
    static let words: [WordItem] = [
        WordItem(id: "bag", word: "bag", phonetic: "/bæɡ/", meaning: "袋子", example: "Can I get a bag, please?", exampleCN: "可以给我一个袋子吗？", tip: "嘴巴张大，像说“爸”，不要读成 bike。"),
        WordItem(id: "receipt", word: "receipt", phonetic: "/rɪˈsiːt/", meaning: "小票 / 收据", example: "Can I have the receipt, please?", exampleCN: "可以把小票给我吗？", tip: "中间的 p 不发音，读作 ri-SEET。"),
        WordItem(id: "price", word: "price", phonetic: "/praɪs/", meaning: "价格", example: "What is the price?", exampleCN: "这个多少钱？", tip: "结尾是 s 的音，轻轻收尾。"),
        WordItem(id: "expensive", word: "expensive", phonetic: "/ɪkˈspensɪv/", meaning: "贵的", example: "That is too expensive.", exampleCN: "那个太贵了。", tip: "重音在中间：ex-PEN-sive。"),
        WordItem(id: "cheap", word: "cheap", phonetic: "/tʃiːp/", meaning: "便宜的", example: "Do you have a cheaper one?", exampleCN: "有便宜一点的吗？", tip: "开头 ch 像“吃”的轻声。"),
        WordItem(id: "discount", word: "discount", phonetic: "/ˈdɪskaʊnt/", meaning: "折扣", example: "Can you give me a discount?", exampleCN: "可以给我打个折吗？", tip: "重音在前面：DIS-count。"),
        WordItem(id: "size", word: "size", phonetic: "/saɪz/", meaning: "尺码 / 大小", example: "Do you have a smaller size?", exampleCN: "有小一号的吗？", tip: "结尾 z 有一点震动感。"),
        WordItem(id: "smaller", word: "smaller", phonetic: "/ˈsmɔːlər/", meaning: "更小的", example: "I need a smaller size.", exampleCN: "我需要小一号的。", tip: "small 后面加 er，尾音轻轻带过。"),
        WordItem(id: "station", word: "station", phonetic: "/ˈsteɪʃn/", meaning: "车站", example: "How do I get to the station?", exampleCN: "去车站怎么走？", tip: "读作 STAY-shun。"),
        WordItem(id: "bathroom", word: "bathroom", phonetic: "/ˈbæθruːm/", meaning: "洗手间", example: "Where is the bathroom?", exampleCN: "洗手间在哪里？", tip: "th 舌尖轻碰牙齿。"),
        WordItem(id: "hotel", word: "hotel", phonetic: "/hoʊˈtel/", meaning: "酒店", example: "I have a reservation.", exampleCN: "我有预订。", tip: "重音在后面：ho-TEL。"),
        WordItem(id: "breakfast", word: "breakfast", phonetic: "/ˈbrekfəst/", meaning: "早餐", example: "Is breakfast included?", exampleCN: "包含早餐吗？", tip: "读作 BREK-fust，不要分开读。"),
        WordItem(id: "menu", word: "menu", phonetic: "/ˈmenjuː/", meaning: "菜单", example: "Can I see the menu, please?", exampleCN: "可以看一下菜单吗？", tip: "读作 MEN-yoo。"),
        WordItem(id: "water", word: "water", phonetic: "/ˈwɔːtər/", meaning: "水", example: "Water, please.", exampleCN: "请给我水。", tip: "美式读法中间像 d 的轻音。"),
        WordItem(id: "ticket", word: "ticket", phonetic: "/ˈtɪkɪt/", meaning: "票", example: "One ticket, please.", exampleCN: "请给我一张票。", tip: "两个短音，干脆利落。"),
        WordItem(id: "airport", word: "airport", phonetic: "/ˈerpɔːrt/", meaning: "机场", example: "Where is the airport bus?", exampleCN: "机场大巴在哪里？", tip: "air + port 拼起来读。"),
        WordItem(id: "photo", word: "photo", phonetic: "/ˈfoʊtoʊ/", meaning: "照片", example: "Can you take a photo for me?", exampleCN: "可以帮我拍张照吗？", tip: "ph 读 f 的音。"),
        WordItem(id: "beautiful", word: "beautiful", phonetic: "/ˈbjuːtɪfl/", meaning: "美丽的", example: "The view is beautiful.", exampleCN: "风景真美。", tip: "读作 BYOO-ti-ful。"),
        WordItem(id: "applepie", word: "apple pie", phonetic: "/ˈæpl paɪ/", meaning: "苹果派", example: "I like apple pie.", exampleCN: "我喜欢苹果派。", tip: "奖励词：派派的派，pie。")
    ]

    static let scenes: [Scene] = [
        Scene(id: "shopping", title: "购物砍价", subtitle: "问价、打折、付款", symbol: "bag.fill", colorName: "orange",
              sentences: [
                SentenceItem(id: "s1", english: "How much is this?", chinese: "这个多少钱？"),
                SentenceItem(id: "s2", english: "That is too expensive.", chinese: "那个太贵了。"),
                SentenceItem(id: "s3", english: "Can you give me a discount?", chinese: "可以给我打个折吗？"),
                SentenceItem(id: "s4", english: "Do you have a smaller size?", chinese: "有小一号的吗？"),
                SentenceItem(id: "s5", english: "Can I pay by Alipay?", chinese: "可以用支付宝付款吗？"),
                SentenceItem(id: "s6", english: "Can I have the receipt, please?", chinese: "可以把小票给我吗？")
              ],
              dialogue: [
                DialogueTurn(id: "d1", prompt: "Hello! Can I help you?", promptCN: "你好，需要帮忙吗？", hint: "试着问价格：How much is this?", keywords: ["how much", "price", "this"], goodReply: "Good! 问价很自然。"),
                DialogueTurn(id: "d2", prompt: "It is fifty dollars.", promptCN: "五十美元。", hint: "觉得贵就说：That is too expensive.", keywords: ["expensive", "too much", "discount"], goodReply: "Nice! 砍价第一步成功。"),
                DialogueTurn(id: "d3", prompt: "Okay, forty dollars for you.", promptCN: "好吧，四十美元卖你。", hint: "答应并付款：Okay, I will take it.", keywords: ["okay", "take", "yes", "good"], goodReply: "Great! 成交啦。"),
                DialogueTurn(id: "d4", prompt: "Cash or card?", promptCN: "现金还是刷卡？", hint: "试试：Can I pay by Alipay?", keywords: ["alipay", "card", "cash", "pay"], goodReply: "Perfect! 付款也搞定。")
              ]),
        Scene(id: "directions", title: "问路出行", subtitle: "车站、洗手间、方向", symbol: "signpost.right.fill", colorName: "blue",
              sentences: [
                SentenceItem(id: "s1", english: "Excuse me, where is the bathroom?", chinese: "打扰一下，洗手间在哪里？"),
                SentenceItem(id: "s2", english: "How do I get to the station?", chinese: "去车站怎么走？"),
                SentenceItem(id: "s3", english: "Is it far from here?", chinese: "离这里远吗？"),
                SentenceItem(id: "s4", english: "Turn left or right?", chinese: "左转还是右转？"),
                SentenceItem(id: "s5", english: "Thank you very much.", chinese: "非常感谢。")
              ],
              dialogue: [
                DialogueTurn(id: "d1", prompt: "Hi, are you lost?", promptCN: "你好，你迷路了吗？", hint: "问车站：Where is the station?", keywords: ["station", "where"], goodReply: "Good! 问得很清楚。"),
                DialogueTurn(id: "d2", prompt: "Go straight and turn left.", promptCN: "直走然后左转。", hint: "问远不远：Is it far?", keywords: ["far", "how long", "minutes"], goodReply: "Nice! 会追问了。"),
                DialogueTurn(id: "d3", prompt: "About five minutes.", promptCN: "大约五分钟。", hint: "道谢：Thank you very much.", keywords: ["thank"], goodReply: "Great! 礼貌满分。")
              ]),
        Scene(id: "hotel", title: "酒店入住", subtitle: "预订、早餐、退房", symbol: "bed.double.fill", colorName: "purple",
              sentences: [
                SentenceItem(id: "s1", english: "I have a reservation.", chinese: "我有预订。"),
                SentenceItem(id: "s2", english: "Is breakfast included?", chinese: "包含早餐吗？"),
                SentenceItem(id: "s3", english: "What time is check-out?", chinese: "几点退房？"),
                SentenceItem(id: "s4", english: "Can I have a quiet room?", chinese: "可以给我一间安静的房间吗？"),
                SentenceItem(id: "s5", english: "The wifi password, please.", chinese: "请告诉我 wifi 密码。")
              ],
              dialogue: [
                DialogueTurn(id: "d1", prompt: "Welcome! Do you have a reservation?", promptCN: "欢迎，有预订吗？", hint: "回答：Yes, I have a reservation.", keywords: ["yes", "reservation"], goodReply: "Good! 入住第一步。"),
                DialogueTurn(id: "d2", prompt: "Your room is on the third floor.", promptCN: "您的房间在三楼。", hint: "问早餐：Is breakfast included?", keywords: ["breakfast", "included"], goodReply: "Nice! 早餐有着落了。"),
                DialogueTurn(id: "d3", prompt: "Yes, from seven to ten.", promptCN: "是的，七点到十点。", hint: "道谢：Thank you so much.", keywords: ["thank", "great", "good"], goodReply: "Perfect! 入住完成。")
              ]),
        Scene(id: "restaurant", title: "餐厅点餐", subtitle: "菜单、推荐、结账", symbol: "fork.knife", colorName: "red",
              sentences: [
                SentenceItem(id: "s1", english: "Can I see the menu, please?", chinese: "可以看一下菜单吗？"),
                SentenceItem(id: "s2", english: "Where is a good place to eat?", chinese: "哪里有好吃的？"),
                SentenceItem(id: "s3", english: "What do you recommend?", chinese: "你推荐什么？"),
                SentenceItem(id: "s4", english: "Water, please.", chinese: "请给我水。"),
                SentenceItem(id: "s5", english: "The bill, please.", chinese: "请结账。")
              ],
              dialogue: [
                DialogueTurn(id: "d1", prompt: "Good evening! Table for two?", promptCN: "晚上好，两位吗？", hint: "回答：Yes, please.", keywords: ["yes", "please", "two"], goodReply: "Good! 落座啦。"),
                DialogueTurn(id: "d2", prompt: "What would you like to drink?", promptCN: "想喝点什么？", hint: "点水：Water, please.", keywords: ["water", "tea", "juice", "coffee"], goodReply: "Nice! 点单成功。"),
                DialogueTurn(id: "d3", prompt: "Anything else?", promptCN: "还要别的吗？", hint: "结账：The bill, please.", keywords: ["bill", "check", "no", "thank"], goodReply: "Great! 一顿饭全程英语。")
              ]),
        Scene(id: "airport", title: "机场交通", subtitle: "登机、行李、打车", symbol: "airplane", colorName: "teal",
              sentences: [
                SentenceItem(id: "s1", english: "Where is gate twelve?", chinese: "十二号登机口在哪里？"),
                SentenceItem(id: "s2", english: "One ticket, please.", chinese: "请给我一张票。"),
                SentenceItem(id: "s3", english: "How much does it cost?", chinese: "这个要多少钱？"),
                SentenceItem(id: "s4", english: "To the airport, please.", chinese: "请去机场。"),
                SentenceItem(id: "s5", english: "I have two bags.", chinese: "我有两个行李箱。")
              ],
              dialogue: [
                DialogueTurn(id: "d1", prompt: "May I see your passport?", promptCN: "可以看一下护照吗？", hint: "递过去：Here you are.", keywords: ["here", "yes", "passport"], goodReply: "Good! 很自然。"),
                DialogueTurn(id: "d2", prompt: "Do you have any bags to check?", promptCN: "有要托运的行李吗？", hint: "回答：Yes, two bags.", keywords: ["bag", "yes", "one", "two", "no"], goodReply: "Nice! 回答清楚。"),
                DialogueTurn(id: "d3", prompt: "Gate twelve, boarding at nine.", promptCN: "十二号口，九点登机。", hint: "道谢：Thank you.", keywords: ["thank", "okay", "great"], goodReply: "Perfect! 顺利登机。")
              ]),
        Scene(id: "sightseeing", title: "风景闲聊", subtitle: "拍照、夸风景、聊天", symbol: "camera.fill", colorName: "green",
              sentences: [
                SentenceItem(id: "s1", english: "Can you take a photo for me?", chinese: "可以帮我拍张照吗？"),
                SentenceItem(id: "s2", english: "The view is beautiful.", chinese: "风景真美。"),
                SentenceItem(id: "s3", english: "Sounds great.", chinese: "听起来很棒。"),
                SentenceItem(id: "s4", english: "I am from China.", chinese: "我来自中国。"),
                SentenceItem(id: "s5", english: "Nice to meet you.", chinese: "很高兴认识你。")
              ],
              dialogue: [
                DialogueTurn(id: "d1", prompt: "Beautiful day, right?", promptCN: "今天天气真好，对吧？", hint: "附和：Yes, the view is beautiful.", keywords: ["yes", "beautiful", "great", "nice"], goodReply: "Good! 闲聊开场成功。"),
                DialogueTurn(id: "d2", prompt: "Where are you from?", promptCN: "你从哪里来？", hint: "回答：I am from China.", keywords: ["china", "from"], goodReply: "Nice! 介绍自己没问题。"),
                DialogueTurn(id: "d3", prompt: "Enjoy your trip!", promptCN: "祝你旅途愉快！", hint: "道谢：Thank you, you too.", keywords: ["thank", "you too"], goodReply: "Great! 完美收尾。")
              ])
    ]

    static func dailyScene() -> Scene {
        let day: Int = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        return scenes[day % scenes.count]
    }

    static func dailyWord() -> WordItem {
        let day: Int = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        return words[day % words.count]
    }
}

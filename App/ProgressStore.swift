import Foundation

@MainActor
final class ProgressStore: ObservableObject {
    @Published var wordsDone: Int
    @Published var sentencesDone: Int
    @Published var dialoguesDone: Int
    @Published var checkInDays: Int

    private let defaults = UserDefaults.standard

    init() {
        wordsDone = defaults.integer(forKey: "wordsDone")
        sentencesDone = defaults.integer(forKey: "sentencesDone")
        dialoguesDone = defaults.integer(forKey: "dialoguesDone")
        let days = defaults.stringArray(forKey: "checkInDayList") ?? []
        checkInDays = days.count
    }

    private func markToday() {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let today = formatter.string(from: Date())
        var days = defaults.stringArray(forKey: "checkInDayList") ?? []
        if !days.contains(today) {
            days.append(today)
            defaults.set(days, forKey: "checkInDayList")
        }
        checkInDays = days.count
    }

    func addWord() {
        wordsDone += 1
        defaults.set(wordsDone, forKey: "wordsDone")
        markToday()
    }

    func addSentence() {
        sentencesDone += 1
        defaults.set(sentencesDone, forKey: "sentencesDone")
        markToday()
    }

    func addDialogue() {
        dialoguesDone += 1
        defaults.set(dialoguesDone, forKey: "dialoguesDone")
        markToday()
    }

    var levelText: String {
        let total = wordsDone + sentencesDone + dialoguesDone * 3
        if total >= 120 { return "旅行达人" }
        if total >= 60 { return "开口自信" }
        if total >= 25 { return "渐入佳境" }
        if total >= 8 { return "刚刚起步" }
        return "新手村"
    }

    var levelProgress: Double {
        let total = Double(wordsDone + sentencesDone + dialoguesDone * 3)
        let value = total / 120.0
        if value > 1.0 { return 1.0 }
        return value
    }
}

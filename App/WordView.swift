import SwiftUI

struct WordView: View {
    @EnvironmentObject var progress: ProgressStore
    @EnvironmentObject var speaker: Speaker
    @StateObject private var recognizer = Recognizer()
    @State private var index: Int = 1
    @State private var counted: Bool = false

    private var word: WordItem {
        CourseData.words[index % CourseData.words.count]
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Text("一次只练一个词 · 第 \(index + 1) / \(CourseData.words.count) 个")
                        .font(.footnote)
                        .foregroundColor(.secondary)

                    VStack(spacing: 10) {
                        Text(word.word)
                            .font(.system(size: 52, weight: .bold))
                        Text(word.phonetic)
                            .foregroundColor(.secondary)
                        Text(word.meaning)
                            .font(.title3)
                            .fontWeight(.semibold)
                        Divider()
                        Text(word.example)
                            .font(.headline)
                            .multilineTextAlignment(.center)
                        Text(word.exampleCN)
                            .foregroundColor(.secondary)
                        Text(word.tip)
                            .font(.footnote)
                            .foregroundColor(.orange)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.secondary.opacity(0.06))
                    .cornerRadius(20)

                    HStack(spacing: 14) {
                        Button(action: { speaker.speak(word.word) }) {
                            Label("听单词", systemImage: "speaker.wave.2.fill")
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(Color.orange.opacity(0.15))
                                .foregroundColor(.orange)
                                .cornerRadius(14)
                        }
                        Button(action: { speaker.speak(word.example) }) {
                            Label("听例句", systemImage: "play.circle.fill")
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(Color.orange.opacity(0.15))
                                .foregroundColor(.orange)
                                .cornerRadius(14)
                        }
                    }

                    RecordButton(recognizer: recognizer)

                    feedbackSection

                    HStack(spacing: 14) {
                        Button(action: previous) {
                            Text("上一个")
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(Color.secondary.opacity(0.12))
                                .cornerRadius(14)
                        }
                        Button(action: next) {
                            Text("下一个词")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(Color.orange)
                                .foregroundColor(.white)
                                .cornerRadius(14)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("单词训练")
            .onChange(of: recognizer.transcript) { _, newValue in
                if !newValue.isEmpty && !counted {
                    let value = ScoreHelper.score(target: word.word, heard: newValue)
                    if value >= 50 {
                        progress.addWord()
                        counted = true
                    }
                }
            }
        }
    }

    private var feedbackSection: some View {
        Group {
            if !recognizer.transcript.isEmpty {
                let value = ScoreHelper.score(target: word.word, heard: recognizer.transcript)
                VStack(spacing: 6) {
                    Text("得分 \(value)")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(value >= 70 ? .green : .orange)
                    Text(ScoreHelper.feedback(score: value))
                        .multilineTextAlignment(.center)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.secondary.opacity(0.06))
                .cornerRadius(16)
            }
        }
    }

    private func next() {
        index = (index + 1) % CourseData.words.count
        counted = false
        recognizer.reset()
    }

    private func previous() {
        index = (index - 1 + CourseData.words.count) % CourseData.words.count
        counted = false
        recognizer.reset()
    }
}

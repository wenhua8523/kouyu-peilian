import SwiftUI

struct SentenceView: View {
    let scene: Scene
    @EnvironmentObject var progress: ProgressStore
    @EnvironmentObject var speaker: Speaker
    @StateObject private var recognizer = Recognizer()
    @State private var index: Int = 0
    @State private var counted: Bool = false

    private var sentence: SentenceItem {
        scene.sentences[index % scene.sentences.count]
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("\(scene.title) · 第 \(index + 1) / \(scene.sentences.count) 句")
                    .font(.footnote)
                    .foregroundColor(.secondary)

                VStack(spacing: 12) {
                    Text(sentence.english)
                        .font(.title2)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                    Text(sentence.chinese)
                        .foregroundColor(.secondary)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.secondary.opacity(0.06))
                .cornerRadius(20)

                Button(action: { speaker.speak(sentence.english) }) {
                    Label("听示范", systemImage: "speaker.wave.2.fill")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.orange.opacity(0.15))
                        .foregroundColor(.orange)
                        .cornerRadius(14)
                }

                RecordButton(recognizer: recognizer)

                feedbackSection

                HStack(spacing: 14) {
                    Button(action: previous) {
                        Text("上一句")
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Color.secondary.opacity(0.12))
                            .cornerRadius(14)
                    }
                    Button(action: next) {
                        Text("下一句")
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
        .navigationTitle("句型跟读")
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: recognizer.transcript) { _, newValue in
            if !newValue.isEmpty && !counted {
                let value = ScoreHelper.score(target: sentence.english, heard: newValue)
                if value >= 50 {
                    progress.addSentence()
                    counted = true
                }
            }
        }
    }

    private var feedbackSection: some View {
        Group {
            if !recognizer.transcript.isEmpty {
                let value = ScoreHelper.score(target: sentence.english, heard: recognizer.transcript)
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
        index = (index + 1) % scene.sentences.count
        counted = false
        recognizer.reset()
    }

    private func previous() {
        index = (index - 1 + scene.sentences.count) % scene.sentences.count
        counted = false
        recognizer.reset()
    }
}

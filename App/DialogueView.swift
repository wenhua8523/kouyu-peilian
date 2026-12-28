import SwiftUI

struct DialogueView: View {
    let scene: Scene
    @EnvironmentObject var progress: ProgressStore
    @EnvironmentObject var speaker: Speaker
    @StateObject private var recognizer = Recognizer()
    @State private var turnIndex: Int = 0
    @State private var finished: Bool = false
    @State private var lastFeedback: String = ""

    private var turn: DialogueTurn {
        scene.dialogue[min(turnIndex, scene.dialogue.count - 1)]
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                if finished {
                    finishedSection
                } else {
                    dialogueSection
                }
            }
            .padding()
        }
        .navigationTitle("对话陪练")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            speaker.speak(turn.prompt)
        }
    }

    private var dialogueSection: some View {
        VStack(spacing: 20) {
            Text("\(scene.title) · 第 \(turnIndex + 1) / \(scene.dialogue.count) 轮")
                .font(.footnote)
                .foregroundColor(.secondary)

            VStack(alignment: .leading, spacing: 10) {
                HStack(spacing: 10) {
                    Image(systemName: "person.wave.2.fill")
                        .foregroundColor(.orange)
                    Text("陪练老师")
                        .fontWeight(.semibold)
                    Spacer()
                    Button(action: { speaker.speak(turn.prompt) }) {
                        Image(systemName: "speaker.wave.2.fill")
                            .foregroundColor(.orange)
                    }
                }
                Text(turn.prompt)
                    .font(.title3)
                    .fontWeight(.bold)
                Text(turn.promptCN)
                    .foregroundColor(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.orange.opacity(0.10))
            .cornerRadius(18)

            VStack(spacing: 6) {
                Text("轮到你回答")
                    .fontWeight(.semibold)
                Text(turn.hint)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            RecordButton(recognizer: recognizer)

            if !lastFeedback.isEmpty {
                Text(lastFeedback)
                    .multilineTextAlignment(.center)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.secondary.opacity(0.06))
                    .cornerRadius(14)
            }

            Button(action: checkAnswer) {
                Text("说完了，看反馈")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }

            Button(action: skipTurn) {
                Text("跳过这一轮")
                    .foregroundColor(.secondary)
            }
        }
    }

    private var finishedSection: some View {
        VStack(spacing: 16) {
            Image(systemName: "party.popper.fill")
                .font(.system(size: 52))
                .foregroundColor(.orange)
            Text("对话完成！")
                .font(.title2)
                .fontWeight(.bold)
            Text("你在「\(scene.title)」场景里全程用英语聊完了，太厉害了。")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            Button(action: restart) {
                Text("再练一次")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }
        }
        .padding(.top, 40)
    }

    private func checkAnswer() {
        recognizer.stop()
        let heard = recognizer.transcript
        if heard.isEmpty {
            lastFeedback = "我还没听到你的回答，点麦克风说一句试试，或者照着提示读。"
            return
        }
        let matched = ScoreHelper.containsKeyword(heard: heard, keywords: turn.keywords)
        if matched {
            lastFeedback = turn.goodReply
        } else {
            lastFeedback = "我听到的是「\(heard)」，意思接近了。可以试试提示里的说法，再说一次，或者点跳过继续。"
            return
        }
        advance()
    }

    private func skipTurn() {
        advance()
    }

    private func advance() {
        if turnIndex + 1 >= scene.dialogue.count {
            finished = true
            progress.addDialogue()
        } else {
            turnIndex += 1
            recognizer.reset()
            let nextPrompt = scene.dialogue[turnIndex].prompt
            speaker.speak(nextPrompt)
        }
    }

    private func restart() {
        turnIndex = 0
        finished = false
        lastFeedback = ""
        recognizer.reset()
        speaker.speak(turn.prompt)
    }
}

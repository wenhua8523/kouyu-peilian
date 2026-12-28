import SwiftUI

struct HomeView: View {
    @EnvironmentObject var progress: ProgressStore
    @EnvironmentObject var speaker: Speaker

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    headerSection
                    dailyChallengeSection
                    pathSection
                    sceneSection
                }
                .padding()
            }
            .navigationTitle("口语陪练")
        }
    }

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("浩，今天也开口说英语")
                .font(.title2)
                .fontWeight(.bold)
            Text("每天 20 分钟，一个词一个词来，不着急。")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }

    private var dailyChallengeSection: some View {
        let scene = CourseData.dailyScene()
        let word = CourseData.dailyWord()
        return VStack(alignment: .leading, spacing: 12) {
            Text("今日挑战")
                .font(.headline)
            HStack(spacing: 12) {
                Image(systemName: "flame.fill")
                    .font(.system(size: 28))
                    .foregroundColor(.orange)
                VStack(alignment: .leading, spacing: 4) {
                    Text("场景：\(scene.title)")
                        .fontWeight(.semibold)
                    Text("今日词：\(word.word) · \(word.meaning)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Spacer()
            }
            NavigationLink(destination: SceneDetailView(scene: scene)) {
                Text("开始今日挑战")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }
            Button(action: { speaker.speak(word.example) }) {
                Label("听今日例句：\(word.example)", systemImage: "speaker.wave.2.fill")
                    .font(.subheadline)
            }
        }
        .padding()
        .background(Color.orange.opacity(0.12))
        .cornerRadius(18)
    }

    private var pathSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("学习路径")
                .font(.headline)
            HStack {
                Text("当前阶段：\(progress.levelText)")
                    .fontWeight(.semibold)
                Spacer()
                Text("打卡 \(progress.checkInDays) 天")
                    .foregroundColor(.secondary)
            }
            ProgressView(value: progress.levelProgress)
                .tint(.orange)
            Text("新手村 → 刚刚起步 → 渐入佳境 → 开口自信 → 旅行达人")
                .font(.footnote)
                .foregroundColor(.secondary)
            HStack(spacing: 16) {
                statItem(title: "单词", value: progress.wordsDone)
                statItem(title: "句型", value: progress.sentencesDone)
                statItem(title: "对话", value: progress.dialoguesDone)
            }
        }
        .padding()
        .background(Color.secondary.opacity(0.08))
        .cornerRadius(18)
    }

    private func statItem(title: String, value: Int) -> some View {
        VStack(spacing: 2) {
            Text("\(value)")
                .font(.title3)
                .fontWeight(.bold)
            Text(title)
                .font(.footnote)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    private var sceneSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("场景练习")
                .font(.headline)
            ForEach(CourseData.scenes) { scene in
                NavigationLink(destination: SceneDetailView(scene: scene)) {
                    SceneRow(scene: scene)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

struct SceneRow: View {
    let scene: Scene

    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(sceneColor(scene.colorName).opacity(0.18))
                    .frame(width: 52, height: 52)
                Image(systemName: scene.symbol)
                    .font(.system(size: 24))
                    .foregroundColor(sceneColor(scene.colorName))
            }
            VStack(alignment: .leading, spacing: 3) {
                Text(scene.title)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
                Text(scene.subtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.secondary.opacity(0.06))
        .cornerRadius(16)
    }
}

struct SceneListView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(CourseData.scenes) { scene in
                        NavigationLink(destination: SceneDetailView(scene: scene)) {
                            SceneRow(scene: scene)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .navigationTitle("场景")
        }
    }
}

struct SceneDetailView: View {
    let scene: Scene

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                VStack(spacing: 8) {
                    Image(systemName: scene.symbol)
                        .font(.system(size: 44))
                        .foregroundColor(sceneColor(scene.colorName))
                    Text(scene.title)
                        .font(.title2)
                        .fontWeight(.bold)
                    Text(scene.subtitle)
                        .foregroundColor(.secondary)
                }
                .padding(.top)

                NavigationLink(destination: SentenceView(scene: scene)) {
                    modeCard(title: "句型跟读", subtitle: "听示范 → 跟读 → 打分反馈", symbol: "waveform")
                }
                .buttonStyle(.plain)

                NavigationLink(destination: DialogueView(scene: scene)) {
                    modeCard(title: "对话陪练", subtitle: "App 提问，你用英语回答", symbol: "bubble.left.and.bubble.right.fill")
                }
                .buttonStyle(.plain)
            }
            .padding()
        }
        .navigationTitle(scene.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func modeCard(title: String, subtitle: String, symbol: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: symbol)
                .font(.system(size: 26))
                .foregroundColor(.orange)
                .frame(width: 44)
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.secondary.opacity(0.06))
        .cornerRadius(16)
    }
}

struct RecordView: View {
    @EnvironmentObject var progress: ProgressStore

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("你的坚持")
                        .font(.title2)
                        .fontWeight(.bold)
                    recordRow(symbol: "calendar.badge.checkmark", title: "打卡天数", value: "\(progress.checkInDays) 天")
                    recordRow(symbol: "textformat.abc", title: "练过的单词", value: "\(progress.wordsDone) 次")
                    recordRow(symbol: "text.quote", title: "练过的句型", value: "\(progress.sentencesDone) 次")
                    recordRow(symbol: "bubble.left.and.bubble.right.fill", title: "完成的对话", value: "\(progress.dialoguesDone) 轮")
                    VStack(alignment: .leading, spacing: 8) {
                        Text("当前阶段：\(progress.levelText)")
                            .fontWeight(.semibold)
                        ProgressView(value: progress.levelProgress)
                            .tint(.orange)
                        Text("目标：90 天，旅游场景开口不慌。已学 bag，下一个 receipt，慢慢来。")
                            .font(.footnote)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color.secondary.opacity(0.08))
                    .cornerRadius(16)
                }
                .padding()
            }
            .navigationTitle("记录")
        }
    }

    private func recordRow(symbol: String, title: String, value: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: symbol)
                .font(.system(size: 22))
                .foregroundColor(.orange)
                .frame(width: 36)
            Text(title)
            Spacer()
            Text(value)
                .fontWeight(.semibold)
        }
        .padding()
        .background(Color.secondary.opacity(0.06))
        .cornerRadius(14)
    }
}

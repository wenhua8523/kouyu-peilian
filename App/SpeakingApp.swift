import SwiftUI

@main
struct SpeakingApp: App {
    @StateObject private var progress = ProgressStore()
    @StateObject private var speaker = Speaker()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(progress)
                .environmentObject(speaker)
        }
    }
}

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("首页", systemImage: "house.fill") }
            SceneListView()
                .tabItem { Label("场景", systemImage: "map.fill") }
            WordView()
                .tabItem { Label("单词", systemImage: "textformat.abc") }
            RecordView()
                .tabItem { Label("记录", systemImage: "chart.bar.fill") }
        }
        .tint(.orange)
    }
}

func sceneColor(_ name: String) -> Color {
    switch name {
    case "orange": return .orange
    case "blue": return .blue
    case "purple": return .purple
    case "red": return .red
    case "teal": return .teal
    case "green": return .green
    default: return .orange
    }
}

struct RecordButton: View {
    @ObservedObject var recognizer: Recognizer

    var body: some View {
        VStack(spacing: 8) {
            Button(action: { recognizer.toggle() }) {
                ZStack {
                    Circle()
                        .fill(recognizer.isRecording ? Color.red : Color.orange)
                        .frame(width: 76, height: 76)
                    Image(systemName: recognizer.isRecording ? "stop.fill" : "mic.fill")
                        .font(.system(size: 30))
                        .foregroundColor(.white)
                }
            }
            Text(recognizer.statusText)
                .font(.footnote)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            if !recognizer.transcript.isEmpty {
                Text("我听到：\(recognizer.transcript)")
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
        }
    }
}

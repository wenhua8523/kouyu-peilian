import Foundation
import AVFoundation
import Speech

@MainActor
final class Speaker: ObservableObject {
    private let synthesizer = AVSpeechSynthesizer()

    func speak(_ text: String) {
        AudioSessionHelper.activate()
        synthesizer.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        utterance.rate = 0.42
        synthesizer.speak(utterance)
    }
}

enum AudioSessionHelper {
    static func activate() {
        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker, .allowBluetooth])
            try session.setActive(true, options: [])
            try session.overrideOutputAudioPort(.speaker)
        } catch {
            // 真机上若失败，界面仍可用，录音按钮会给出提示。
        }
    }
}

@MainActor
final class Recognizer: ObservableObject {
    @Published var transcript: String = ""
    @Published var isRecording: Bool = false
    @Published var statusText: String = "点麦克风开始跟读"

    private let speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: "en-US"))
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private let audioEngine = AVAudioEngine()

    func toggle() {
        if isRecording {
            stop()
        } else {
            start()
        }
    }

    func reset() {
        stop()
        transcript = ""
        statusText = "点麦克风开始跟读"
    }

    private func start() {
        SFSpeechRecognizer.requestAuthorization { [weak self] status in
            Task { @MainActor in
                guard let self = self else { return }
                if status != .authorized {
                    self.statusText = "语音识别没授权，去设置里打开再试"
                    return
                }
                AVAudioSession.sharedInstance().requestRecordPermission { granted in
                    Task { @MainActor in
                        if granted {
                            self.beginRecording()
                        } else {
                            self.statusText = "麦克风没授权，去设置里打开再试"
                        }
                    }
                }
            }
        }
    }

    private func beginRecording() {
        stopEngineOnly()
        AudioSessionHelper.activate()
        transcript = ""
        let request = SFSpeechAudioBufferRecognitionRequest()
        request.shouldReportPartialResults = true
        recognitionRequest = request

        let inputNode = audioEngine.inputNode
        let format = inputNode.outputFormat(forBus: 0)
        inputNode.removeTap(onBus: 0)
        inputNode.installTap(onBus: 0, bufferSize: 1024, format: format) { buffer, _ in
            request.append(buffer)
        }

        do {
            audioEngine.prepare()
            try audioEngine.start()
        } catch {
            statusText = "录音启动失败，再点一次试试"
            return
        }

        isRecording = true
        statusText = "正在听你读…读完再点一次麦克风"

        recognitionTask = speechRecognizer?.recognitionTask(with: request) { [weak self] result, error in
            Task { @MainActor in
                guard let self = self else { return }
                if let result = result {
                    self.transcript = result.bestTranscription.formattedString
                }
                if error != nil || (result?.isFinal ?? false) {
                    self.stopEngineOnly()
                    self.isRecording = false
                    if self.transcript.isEmpty {
                        self.statusText = "没听清，再试一次，靠近一点读"
                    } else {
                        self.statusText = "听到了，看看反馈吧"
                    }
                }
            }
        }
    }

    func stop() {
        recognitionRequest?.endAudio()
        stopEngineOnly()
        isRecording = false
        if !transcript.isEmpty {
            statusText = "听到了，看看反馈吧"
        }
    }

    private func stopEngineOnly() {
        if audioEngine.isRunning {
            audioEngine.stop()
            audioEngine.inputNode.removeTap(onBus: 0)
        }
        recognitionTask?.cancel()
        recognitionTask = nil
        recognitionRequest = nil
    }
}

enum ScoreHelper {
    static func normalize(_ text: String) -> [String] {
        let lowered = text.lowercased()
        let cleaned = lowered.unicodeScalars.map { scalar -> Character in
            if CharacterSet.alphanumerics.contains(scalar) || scalar == " " {
                return Character(scalar)
            }
            return " "
        }
        let joined = String(cleaned)
        return joined.split(separator: " ").map { String($0) }
    }

    static func score(target: String, heard: String) -> Int {
        let targetWords = normalize(target)
        let heardWords = normalize(heard)
        if targetWords.isEmpty || heardWords.isEmpty { return 0 }
        var hit = 0
        for word in targetWords {
            if heardWords.contains(word) {
                hit += 1
            }
        }
        return Int(Double(hit) / Double(targetWords.count) * 100.0)
    }

    static func feedback(score: Int) -> String {
        if score >= 90 { return "太棒了，读得非常准！" }
        if score >= 70 { return "很好，意思完全到了，再慢一点更稳。" }
        if score >= 40 { return "有进步，听一遍示范，再跟读一次。" }
        return "没关系，初学者都这样。先听示范，一个词一个词来。"
    }

    static func containsKeyword(heard: String, keywords: [String]) -> Bool {
        let lowered = heard.lowercased()
        for keyword in keywords {
            if lowered.contains(keyword) {
                return true
            }
        }
        return false
    }
}

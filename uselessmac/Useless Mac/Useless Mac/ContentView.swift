import SwiftUI
import AppKit
import UserNotifications
import PhotosUI

// MARK: - Enums cấu hình
enum AudioHapticMode {
    case all, hapticOnly, muted
    
    var next: AudioHapticMode {
        switch self {
        case .all: return .hapticOnly
        case .hapticOnly: return .muted
        case .muted: return .all
        }
    }
    
    var iconName: String {
        switch self {
        case .all: return "speaker.wave.3.fill"
        case .hapticOnly: return "hand.tap.fill" // Chế độ rung Trackpad + lắc cửa sổ
        case .muted: return "speaker.slash.fill"
        }
    }
}

enum BackgroundMode {
    case randomColor, black, customImage
    
    var iconName: String {
        switch self {
        case .randomColor: return "paintpalette.fill"
        case .black: return "moon.fill"
        case .customImage: return "photo.fill"
        }
    }
}

// MARK: - Giao diện chính macOS
struct ContentView: View {
    @State private var gioihan = Int.random(in: 10...30)
    @State private var tapCount = 0
    @State private var buttonScale: CGFloat = 1.0
    @State private var showFakeCrash = false
    @State private var fakeCrashLog = ""
    
    // States cấu hình
    @State private var audioMode: AudioHapticMode = .all
    @State private var bgMode: BackgroundMode = .randomColor
    @State private var customBgImage: Image? = nil
    @State private var selectedPhotoItem: PhotosPickerItem? = nil
    @State private var showPhotoPicker = false
    
    @State private var bgColor = Color.indigo
    @State private var buttonColor = Color.pink
    
    let messages = [
        "What!",
        "Mắt dính đờm?",
        "T đang rất nghiêm túc!",
        "Bấm phím làm gì?",
        "STFU!",
        "Dừng lại đi son, xin đấy!",
        "Tay robot à?",
        "Cảnh báo lần 1!",
        "Cảnh báo lần 2!",
        "Cảnh báo lần cuối!",
        "Lỳ vcl",
        "Sắp có biến rồi đấy!",
        "Vẫn bấm tiếp à?",
        "Đừng trách t nhé!",
        "Hệ thống đang quá tải!",
        "Sắp sập rồi đấy...",
        "LẦN CUỐI CÙNG!!!"
    ]
    
    // Danh sách âm thanh hệ thống có sẵn trên macOS
    let macSoundNames = ["Basso", "Blow", "Bottle", "Frog", "Funk", "Glass", "Hero", "Morse", "Ping", "Pop", "Purr", "Sosumi", "Submarine", "Tink"]
    
    var currentMessage: String {
        if tapCount == 0 { return "Đừng bấm!" }
        if tapCount >= gioihan { return "TỰ HỦY!!!" }
        let index = min(tapCount - 1, messages.count - 1)
        return messages[index]
    }
    
    var body: some View {
        ZStack {
            // Lớp nền (Background)
            Group {
                if bgMode == .randomColor {
                    bgColor
                        .animation(.easeInOut(duration: 0.4), value: bgColor)
                } else if bgMode == .black {
                    Color.black
                } else if bgMode == .customImage, let customBgImage = customBgImage {
                    customBgImage
                        .resizable()
                        .scaledToFill()
                        .blur(radius: 15)
                } else {
                    Color.black
                }
            }
            .ignoresSafeArea()
            
            Rectangle()
                .fill(.ultraThinMaterial)
                .ignoresSafeArea()
            
            VStack {
                // Thanh menu trên cùng
                HStack {
                    Button(action: {
                        audioMode = audioMode.next
                    }) {
                        Image(systemName: audioMode.iconName)
                            .font(.title2)
                            .foregroundColor(.white)
                            .frame(width: 40, height: 40)
                            .background(Color.black.opacity(0.3))
                            .clipShape(Circle())
                    }
                    .buttonStyle(.plain)
                    
                    Spacer()
                    
                    Menu {
                        Button("Màu ngẫu nhiên") { bgMode = .randomColor }
                        Button("Màu đen") { bgMode = .black }
                        Button("Ảnh tùy chỉnh") {
                            showPhotoPicker = true
                        }
                    } label: {
                        Image(systemName: bgMode.iconName)
                            .font(.title2)
                            .foregroundColor(.white)
                            .frame(width: 40, height: 40)
                            .background(Color.black.opacity(0.3))
                            .clipShape(Circle())
                    }
                    .menuStyle(.borderlessButton)
                    .frame(width: 40, height: 40)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                
                Spacer()
                
                // Nội dung chính
                VStack(spacing: 35) {
                    Text("Số lần ngoan cố: \(tapCount)")
                        .font(.system(size: 20, weight: .bold, design: .monospaced))
                        .foregroundColor(.white)
                        .blendMode(.difference)
                    
                    Button(action: handleTap) {
                        Text(currentMessage)
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .blendMode(.difference)
                            .multilineTextAlignment(.center)
                            .padding(20)
                            .frame(width: 220, height: 220)
                            .background(
                                Circle()
                                    .fill(buttonColor)
                                    .overlay(
                                        Circle().stroke(Color.white.opacity(0.4), lineWidth: 2)
                                    )
                            )
                            .shadow(color: buttonColor.opacity(0.5), radius: 25, x: 0, y: 10)
                            .scaleEffect(buttonScale)
                    }
                    .buttonStyle(.plain)
                    // Hỗ trợ bấm phím Space hoặc Enter trên bàn phím Mac cũng tính là bấm nút
                    .keyboardShortcut(.space, modifiers: [])
                }
                
                Spacer()
                Spacer()
            }
            
            // Màn hình Kernel Panic giả lập
            if showFakeCrash {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.yellow)
                            .font(.title)
                        Text("KERNEL PANIC DETECTED")
                            .font(.system(size: 18, weight: .bold, design: .monospaced))
                            .foregroundColor(.red)
                    }
                    
                    Text(fakeCrashLog)
                        .font(.system(size: 13, design: .monospaced))
                        .foregroundColor(.green)
                        .lineSpacing(4)
                    
                    Spacer().frame(height: 20)
                    
                    HStack {
                        ProgressView()
                            .controlSize(.small)
                            .colorScheme(.dark)
                        Text(" Dọn dẹp bộ nhớ trước khi tắt ứng dụng...")
                            .font(.system(size: 12, design: .monospaced))
                            .foregroundColor(.gray)
                    }
                }
                .padding(30)
            }
        }
        .frame(minWidth: 420, minHeight: 520)
        .photosPicker(isPresented: $showPhotoPicker, selection: $selectedPhotoItem, matching: .images)
        .onChange(of: selectedPhotoItem) { newItem in
            guard let newItem = newItem else { return }
            Task {
                if let data = try? await newItem.loadTransferable(type: Data.self),
                   let nsImage = NSImage(data: data) {
                    await MainActor.run {
                        customBgImage = Image(nsImage: nsImage)
                        bgMode = .customImage
                    }
                }
            }
        }
        .onAppear {
            requestNotificationPermission()
        }
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.willTerminateNotification)) { _ in
            // Nếu người dùng bấm Cmd+Q thoát ngang khi đang bấm dở
            if tapCount > 0 && !showFakeCrash {
                sendTrollNotification { }
            }
        }
    }
    
    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { _, error in
            if let error = error { print("Lỗi xin quyền thông báo: \(error)") }
        }
    }
    
    private func sendTrollNotification(completion: @escaping () -> Void) {
        let content = UNMutableNotificationContent()
        content.title = "Thông báo vô dụng"
        content.body = "Chúc mừng bạn đã bỏ ra \(tapCount) lần bấm chỉ để thoát một ứng dụng 🤣🤣🤪🤪"
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 0.1, repeats: false)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error { print("Lỗi gửi thông báo: \(error)") }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                completion()
            }
        }
    }
    
    private func handleTap() {
        guard !showFakeCrash else { return }
        
        tapCount += 1
        
        changeRandomColors()
        playTrollSound()
        triggerMacHapticAndShake()
        
        withAnimation(.spring(response: 0.15, dampingFraction: 0.4)) {
            buttonScale = 0.85
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            withAnimation { buttonScale = 1.0 }
        }
        
        if tapCount >= gioihan {
            triggerFakeCrash()
        }
    }
    
    private func triggerMacHapticAndShake() {
        guard audioMode == .all || audioMode == .hapticOnly else { return }
        
        // 1. Rung Force Touch Trackpad (nếu máy dùng trackpad hỗ trợ rung)
        NSHapticFeedbackManager.defaultPerformer.perform(.generic, performanceTime: .now)
        
        // 2. Rung lắc toàn bộ cửa sổ app trên màn hình Mac
        if let window = NSApplication.shared.windows.first {
            let origin = window.frame.origin
            let shakeDistance: CGFloat = tapCount >= 10 ? 14 : 7
            
            DispatchQueue.main.async {
                window.setFrameOrigin(NSPoint(x: origin.x - shakeDistance, y: origin.y))
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.04) {
                window.setFrameOrigin(NSPoint(x: origin.x + shakeDistance, y: origin.y))
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.08) {
                window.setFrameOrigin(origin)
            }
        }
    }
    
    private func changeRandomColors() {
        let palette: [Color] = [.red, .blue, .purple, .orange, .green, .pink, .yellow, .cyan, .mint]
        withAnimation {
            if bgMode == .randomColor {
                bgColor = palette.randomElement() ?? .indigo
            }
            buttonColor = palette.randomElement() ?? .pink
        }
    }
    
    private func playTrollSound() {
        guard audioMode == .all else { return }
        if let soundName = macSoundNames.randomElement(),
           let sound = NSSound(named: NSSound.Name(soundName)) {
            sound.play()
        }
    }
    
    private func triggerFakeCrash() {
        fakeCrashLog = """
        [ERR 0x8F90A2] Memory allocation failure.
        [WARN] User stubbornness reached \(gioihan)/\(gioihan) limit.
        [HALT] System corrupted: /Library/Preferences/com.lamc.useless.plist
        Initiating emergency dump in 2.5s...
        """
        
        withAnimation(.easeIn(duration: 0.2)) {
            showFakeCrash = true
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            sendTrollNotification {
                NSApplication.shared.terminate(nil)
            }
        }
    }
}

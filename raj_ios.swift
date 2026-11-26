import SwiftUI
import UIKit

@main
struct RAJXDragHeadshotApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView().preferredColorScheme(.dark)
        }
    }
}

struct ContentView: View {
    @State private var target = CGPoint(x: 0.5, y: 0.35)
    @State private var hits = 0
    @State private var attempts = 0

    var body: some View {
        VStack(spacing: 15) {
            Text("RAJX DRAG HEADSHOT PRO")
                .font(.system(size: 23, weight: .heavy, design: .rounded))
                .multilineTextAlignment(.center)

            Text("DRAG AIM TRAINER • iPHONE")
                .font(.caption.bold()).foregroundStyle(.secondary)

            Text("DISPLAY: \(UIScreen.main.maximumFramesPerSecond) Hz")
                .font(.headline).foregroundStyle(.green)

            Text("Offline touch practice. This app does not connect to or modify Free Fire.")
                .font(.footnote).multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            GeometryReader { geo in
                ZStack {
                    RoundedRectangle(cornerRadius: 18)
                        .fill(Color(red: 0.075, green: 0.09, blue: 0.14))

                    Circle()
                        .fill(Color.red)
                        .frame(width: 76, height: 76)
                        .overlay(Circle().stroke(.white, lineWidth: 3))
                        .position(x: target.x * geo.size.width,
                                  y: target.y * geo.size.height)

                    Color.clear
                        .contentShape(Rectangle())
                        .gesture(DragGesture(minimumDistance: 0)
                            .onChanged { value in
                                let tx = target.x * geo.size.width
                                let ty = target.y * geo.size.height
                                let dx = value.location.x - tx
                                let dy = value.location.y - ty
                                if dx * dx + dy * dy < 62 * 62 {
                                    hits += 1
                                    attempts += 1
                                    target = CGPoint(x: .random(in: 0.15...0.85),
                                                     y: .random(in: 0.15...0.82))
                                }
                            })
                    VStack {
                        Spacer()
                        Text("DRAG TOWARD THE TARGET")
                            .font(.caption.bold())
                            .foregroundStyle(.white.opacity(0.7))
                            .padding(.bottom, 14)
                    }
                    .allowsHitTesting(false)
                }
                .onAppear {
                    if target == CGPoint(x: 0.5, y: 0.35) {
                        target = CGPoint(x: 0.68, y: 0.38)
                    }
                }
            }
            .frame(minHeight: 300)

            HStack(spacing: 28) {
                Text("HITS: \(hits)")
                Text("ATTEMPTS: \(attempts)")
            }.font(.headline.monospacedDigit())

            Button("RESET TRAINING") {
                hits = 0
                attempts = 0
                target = CGPoint(x: 0.68, y: 0.38)
            }
            .buttonStyle(.borderedProminent).tint(.red)

            Text("Display refresh rate is not game FPS. This app cannot unlock 144 FPS or provide automatic aiming.")
                .font(.caption2).multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding(20)
        .background(Color(red: 0.035, green: 0.043, blue: 0.07).ignoresSafeArea())
    }
}

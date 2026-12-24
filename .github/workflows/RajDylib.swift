import SwiftUI

public struct RajDylib {
public init() {}

public static let telegramURL =
    URL(string: "https://t.me/+OHRi7I6mae1hYzU1")!
}

public struct TelegramRedirectView: View {
@Environment(.openURL) private var openURL
@State private var dismissed = false

public init() {}

public var body: some View {
    ZStack {
        Color.black.ignoresSafeArea()

        VStack(spacing: 24) {
            Spacer()

            Image("Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 180, height: 180)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.red, lineWidth: 3))

            Text("RAJXPRO")
                .font(.system(size: 34, weight: .heavy))
                .foregroundColor(.white)

            Spacer()

            if dismissed {
                Text("ठीक है, कोई बात नहीं 👍")
                    .foregroundColor(.white)
            } else {
                Text("क्या आप हमारे Telegram चैनल से जुड़ना चाहेंगे?")
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)

                Button {
                    openURL(RajDylib.telegramURL)
                } label: {
                    Text("Join Telegram")
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.red)
                        .cornerRadius(14)
                }

                Button {
                    dismissed = true
                } label: {
                    Text("No Thanks")
                        .foregroundColor(.red)
                }
            }
        }
        .padding()
    }
}
}

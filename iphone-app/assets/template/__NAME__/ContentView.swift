import SwiftUI

struct ContentView: View {
    @State private var taps = 0

    var body: some View {
        VStack(spacing: 24) {
            Text("__DISPLAY_NAME__")
                .font(.largeTitle.bold())
            Text("Taps: \(taps)")
                .font(.title2)
                .monospacedDigit()
            Button("Tap me") { taps += 1 }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

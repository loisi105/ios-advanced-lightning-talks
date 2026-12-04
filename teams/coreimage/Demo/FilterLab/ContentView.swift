import CoreImage.CIFilterBuiltins
import SwiftUI
import UIKit

struct ContentView: View {
    private static let context = CIContext()
    private static let landscape = UIImage(named: "SamplePhoto")
    private static let input = landscape.flatMap { CIImage(image: $0) }

    @State private var intensity = 0.0
    @State private var preview: UIImage?

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Sepia filter")
                .font(.largeTitle.bold())

            if let image = preview ?? Self.landscape {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .accessibilityLabel("Mountain landscape at sunset")
            }

            HStack {
                Text("Intensity")
                Spacer()
                Text(intensity, format: .percent.precision(.fractionLength(0)))
                    .monospacedDigit()
            }

            Slider(value: $intensity, in: 0...1) {
                Text("Sepia intensity")
            }
            .onChange(of: intensity) { _, value in
                preview = sepia(intensity: Float(value))
            }
        }
        .padding(24)
    }

    private func sepia(intensity: Float) -> UIImage? {
        guard let input = Self.input else { return nil }

        let filter = CIFilter.sepiaTone()
        filter.inputImage = input
        filter.intensity = intensity

        guard let output = filter.outputImage,
              let pixels = Self.context.createCGImage(output, from: input.extent)
        else { return nil }

        return UIImage(cgImage: pixels)
    }
}

import XCTest
@testable import RetroEffects
import UIKit

final class RetroEffectsTests: XCTestCase {
    func testNoiseIsDeterministicForSameSeed() {
        let first = RetroNoise.noiseImage(seed: 6, size: 8)
        let second = RetroNoise.noiseImage(seed: 6, size: 8)
        XCTAssertEqual(pixelData(of: first), pixelData(of: second))
    }

    func testNoiseVariesAcrossSeeds() {
        let first = RetroNoise.noiseImage(seed: 6, size: 8)
        let second = RetroNoise.noiseImage(seed: 7, size: 8)
        XCTAssertNotEqual(pixelData(of: first), pixelData(of: second))
    }

    func testNoiseImageHasRequestedSize() {
        let image = RetroNoise.noiseImage(seed: 6, size: 32)
        XCTAssertEqual(image.size, CGSize(width: 32, height: 32))
    }

    func testTiledNoiseFollowsSeedToken() {
        let first = RetroNoise.tiledNoiseImage(seed: 6)
        let second = RetroNoise.tiledNoiseImage(seed: 6)
        let other = RetroNoise.tiledNoiseImage(seed: 7)
        XCTAssertEqual(pixelData(of: first), pixelData(of: second))
        XCTAssertNotEqual(pixelData(of: first), pixelData(of: other))
    }

    private func pixelData(of image: UIImage) -> [UInt8] {
        let cgImage = image.cgImage!
        let width = cgImage.width
        let height = cgImage.height
        var data = [UInt8](repeating: 0, count: width * height * 4)
        let context = CGContext(
            data: &data,
            width: width,
            height: height,
            bitsPerComponent: 8,
            bytesPerRow: width * 4,
            space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        )!
        context.draw(cgImage, in: CGRect(x: 0, y: 0, width: width, height: height))
        return data
    }
}

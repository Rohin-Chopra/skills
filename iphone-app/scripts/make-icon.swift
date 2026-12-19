// Draw a simple app icon: one or two letters on a coloured background.
//   xcrun swift make-icon.swift <letters> <hex colour> <output.png>
import AppKit

let args = CommandLine.arguments
guard args.count == 4, let rgb = UInt32(args[2], radix: 16) else {
    print("usage: make-icon.swift <letters> <hex colour> <output.png>")
    exit(1)
}
let size = 1024
// App icons must be opaque, so there is no alpha channel.
let context = CGContext(
    data: nil, width: size, height: size, bitsPerComponent: 8, bytesPerRow: 0,
    space: CGColorSpace(name: CGColorSpace.sRGB)!,
    bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
NSGraphicsContext.current = NSGraphicsContext(cgContext: context, flipped: false)
NSColor(
    srgbRed: CGFloat(rgb >> 16 & 255) / 255, green: CGFloat(rgb >> 8 & 255) / 255,
    blue: CGFloat(rgb & 255) / 255, alpha: 1
).setFill()
NSRect(x: 0, y: 0, width: size, height: size).fill()

let text = NSAttributedString(string: args[1], attributes: [
    .font: NSFont.systemFont(ofSize: args[1].count > 1 ? 460 : 640, weight: .bold),
    .foregroundColor: NSColor.white,
])
let box = text.size()
text.draw(at: NSPoint(x: (CGFloat(size) - box.width) / 2, y: (CGFloat(size) - box.height) / 2))

let png = NSBitmapImageRep(cgImage: context.makeImage()!).representation(using: .png, properties: [:])!
try png.write(to: URL(fileURLWithPath: args[3]))

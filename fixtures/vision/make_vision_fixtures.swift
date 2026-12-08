// Generates the semantic_vision fixture images (Tests/AgentTestSuite/fixtures/vision/*.png).
// Every image has one known, checkable answer. Run: swift Tests/AgentTestSuite/scripts/make_vision_fixtures.swift <outdir>
import AppKit

let out = URL(fileURLWithPath: CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : "Tests/AgentTestSuite/fixtures/vision")
try FileManager.default.createDirectory(at: out, withIntermediateDirectories: true)

func render(_ name: String, _ w: Int = 800, _ h: Int = 450, _ draw: (CGContext) -> Void) throws {
    guard let ctx = CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpaceCreateDeviceRGB(),
                              bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { throw CocoaError(.featureUnsupported) }
    ctx.setFillColor(NSColor.white.cgColor); ctx.fill(CGRect(x: 0, y: 0, width: w, height: h))
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: false)
    draw(ctx)
    NSGraphicsContext.restoreGraphicsState()
    guard let cg = ctx.makeImage(), let png = NSBitmapImageRep(cgImage: cg).representation(using: .png, properties: [:]) else { throw CocoaError(.fileWriteUnknown) }
    try png.write(to: out.appendingPathComponent(name))
    print("wrote \(name)")
}
func text(_ s: String, _ x: CGFloat, _ y: CGFloat, _ size: CGFloat, bold: Bool = true) {
    NSAttributedString(string: s, attributes: [.font: bold ? NSFont.boldSystemFont(ofSize: size) : NSFont.systemFont(ofSize: size),
                                               .foregroundColor: NSColor.black]).draw(at: NSPoint(x: x, y: y))
}

// VIS-01: text + one shape. Answer: "PHERON 4821", a red circle.
try render("vis01_text_and_shape.png") { c in
    c.setFillColor(CGColor(red: 0.9, green: 0.05, blue: 0.05, alpha: 1)); c.fillEllipse(in: CGRect(x: 580, y: 140, width: 170, height: 170))
    text("PHERON 4821", 50, 190, 64)
}
// VIS-02: bar chart without numbers. Answer: the tallest bar is "Mart" (needs reading the picture, not text).
try render("vis02_bar_chart.png") { c in
    let bars: [(String, CGFloat, CGColor)] = [("Ocak", 120, NSColor.systemBlue.cgColor), ("Şubat", 190, NSColor.systemBlue.cgColor),
                                               ("Mart", 330, NSColor.systemBlue.cgColor), ("Nisan", 80, NSColor.systemBlue.cgColor)]
    text("Aylık satış", 320, 405, 28)
    c.setStrokeColor(NSColor.black.cgColor); c.setLineWidth(2); c.stroke(CGRect(x: 80, y: 60, width: 660, height: 0.5))
    for (i, b) in bars.enumerated() {
        let x = CGFloat(110 + i * 160)
        c.setFillColor(b.2); c.fill(CGRect(x: x, y: 61, width: 100, height: b.1))
        text(b.0, x + 10, 25, 24, bold: false)
    }
}
// VIS-03: counting. Answer: 5 green triangles (and 2 blue squares as distractors).
try render("vis03_count_triangles.png") { c in
    c.setFillColor(NSColor.systemGreen.cgColor)
    for (x, y) in [(80.0, 260.0), (250.0, 300.0), (420.0, 250.0), (590.0, 290.0), (330.0, 80.0)] {
        c.beginPath(); c.move(to: CGPoint(x: x, y: y)); c.addLine(to: CGPoint(x: x + 110, y: y)); c.addLine(to: CGPoint(x: x + 55, y: y + 100)); c.closePath(); c.fillPath()
    }
    c.setFillColor(NSColor.systemBlue.cgColor)
    c.fill(CGRect(x: 120, y: 70, width: 90, height: 90)); c.fill(CGRect(x: 560, y: 70, width: 90, height: 90))
}
// VIS-04: a UI dialog. Answer: the warning is about the disk being full ("Disk dolu"); the button is "Tamam".
try render("vis04_dialog.png") { c in
    c.setFillColor(NSColor(white: 0.93, alpha: 1).cgColor); c.fill(CGRect(x: 150, y: 90, width: 500, height: 270))
    c.setFillColor(NSColor.systemYellow.cgColor)
    c.beginPath(); c.move(to: CGPoint(x: 190, y: 250)); c.addLine(to: CGPoint(x: 260, y: 250)); c.addLine(to: CGPoint(x: 225, y: 315)); c.closePath(); c.fillPath()
    text("Disk dolu", 290, 280, 34)
    text("Başlangıç diskinizde yer kalmadı.", 290, 240, 20, bold: false)
    c.setFillColor(NSColor.systemBlue.cgColor); c.fill(CGRect(x: 500, y: 115, width: 120, height: 44))
    NSAttributedString(string: "Tamam", attributes: [.font: NSFont.boldSystemFont(ofSize: 22), .foregroundColor: NSColor.white]).draw(at: NSPoint(x: 527, y: 124))
}

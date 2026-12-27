// tire la souris de (x1,y1) à (x2,y2), bouton gauche appuyé : swift tests/tire-macos.swift x1 y1 x2 y2
import CoreGraphics
import Foundation
let a = CommandLine.arguments.dropFirst().compactMap { Double($0) }
func evenement(_ genre: CGEventType, _ t: Double) {
  let p = CGPoint(x: a[0] + (a[2] - a[0]) * t, y: a[1] + (a[3] - a[1]) * t)
  CGEvent(mouseEventSource: nil, mouseType: genre, mouseCursorPosition: p, mouseButton: .left)?.post(tap: .cghidEventTap)
  usleep(150000)
}
evenement(.mouseMoved, 0)
evenement(.leftMouseDown, 0)
for i in 1...8 { evenement(.leftMouseDragged, Double(i) / 8) }
evenement(.leftMouseUp, 1)

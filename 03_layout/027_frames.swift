// 027: Frames
//
// .frame() wraps a view in an invisible box of the size you give. The view
// inside still picks its own size, and the frame places it, centered unless
// you say otherwise. A frame can be fixed (width:), or flexible
// (minWidth:, maxWidth:). `maxWidth: .infinity` means "as wide as you are
// offered", the usual way to make a view fill a row.
//
// Run: ./run 27

import SwiftUI

public struct Lesson: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            // A fixed frame. The text is still its own size, centered inside.
            Text("fixed 200 x 60")
                .background(.yellow)
                .frame(width: 200, height: 60)
                .border(.red)

            // The alignment places the view inside the frame.
            Text("topLeading")
                .frame(width: 200, height: 60, alignment: .topLeading)
                .border(.red)

            // Flexible: fill the width offered.
            Text("maxWidth: .infinity")
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .background(.mint.opacity(0.4))

            // Fill, with the text on the leading edge.
            Text("leading, full width")
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 8)
                .background(.mint.opacity(0.4))

            // A minimum and a maximum: at least 100 tall, at most 200 wide.
            Text("min height 100, max width 200")
                .frame(maxWidth: 200, minHeight: 100)
                .background(.orange.opacity(0.3))

            // Too small a frame: the text wraps, or is cut short with "...".
            Text("This text is too long for its frame")
                .frame(width: 120, height: 40)
                .border(.red)

            // fixedSize: take your ideal size, whatever the parent offers.
            Text("fixedSize ignores the frame")
                .fixedSize()
                .frame(width: 120, height: 40)
                .border(.red)
        }
        .padding()
    }
}

// Remember the order rule (lesson 004): a background before .frame() hugs the
// view, after it fills the frame. A Color or shape with no frame fills all the
// space it is offered.

// TRY IT: move .background(.yellow) on the first text to after the frame.

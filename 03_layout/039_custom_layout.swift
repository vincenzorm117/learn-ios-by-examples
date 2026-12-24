// 039: A custom Layout
//
// When stacks and grids can't express a layout, write your own with the
// Layout protocol. It follows the usual rule in two steps. sizeThatFits gets
// the space offered and returns the size the layout wants, after asking its
// subviews for theirs. placeSubviews then puts each subview at a point. Here,
// a flow layout puts tags in rows, starting a new row when one is full.
//
// Run: ./run 39

import SwiftUI

public struct Lesson: View {
    public init() {}

    private let tags = ["Swift", "SwiftUI", "UIKit", "Layout", "iOS", "Xcode",
                        "Simulator", "Grid", "Stacks", "Frames", "Spacer", "Padding",
                        "ScrollView", "Lazy", "Geometry", "Size classes"]

    public var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Flow layout").font(.largeTitle.bold())
            // Used like any other container.
            FlowLayout(spacing: 8) {
                ForEach(tags, id: \.self) { tag in
                    Text(tag)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(.blue.opacity(0.15), in: .capsule)
                }
            }
            .border(.gray.opacity(0.3))
        }
        .padding()
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    // Works out where each subview goes, given a width to fill. Both methods
    // below use it, so they always agree.
    private func arrange(_ sizes: [CGSize], width: CGFloat) -> (points: [CGPoint], size: CGSize) {
        var points: [CGPoint] = []
        var x: CGFloat = 0, y: CGFloat = 0, rowHeight: CGFloat = 0, widest: CGFloat = 0
        for size in sizes {
            // Start a new row if this one would overflow (but never leave a row empty).
            if x > 0 && x + size.width > width {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            points.append(CGPoint(x: x, y: y))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
            widest = max(widest, x - spacing)
        }
        return (points, CGSize(width: widest, height: y + rowHeight))
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        // Ask each subview for its ideal size.
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        // No width offered means "as wide as you like".
        let size = arrange(sizes, width: proposal.width ?? .infinity).size
        let offered = proposal.width.map { String(Int($0)) } ?? "any"
        print("sizeThatFits: offered \(offered), want \(Int(size.width)) x \(Int(size.height))")
        return size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        let points = arrange(sizes, width: bounds.width).points
        for (subview, point) in zip(subviews, points) {
            // Points are relative to our own bounds, which may not start at zero.
            subview.place(at: CGPoint(x: bounds.minX + point.x, y: bounds.minY + point.y),
                          proposal: .unspecified)
        }
    }
}

// Both methods are required. With only one:
// struct HalfLayout: Layout { func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {} } // ERROR: type 'HalfLayout' does not conform to protocol 'Layout'

// The `cache` parameter can store work between the two calls; `()` means no
// cache. In UIKit, the same job is a custom UICollectionViewLayout.

// TRY IT: center each row, by shifting its points right by half the space
// left over at the end of the row.

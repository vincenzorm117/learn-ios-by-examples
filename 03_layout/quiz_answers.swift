// Worked answers for quiz 3: Layout
//
// There is often more than one good answer. If the checks pass, yours is fine.

import SwiftUI

// 1. An HStack's width is its children's widths plus the spacing between
// each pair. Return it. (Lesson 025)
func stackWidth(_ widths: [CGFloat], spacing: CGFloat) -> CGFloat {
    guard !widths.isEmpty else { return 0 }
    return widths.reduce(0, +) + spacing * CGFloat(widths.count - 1)
}

// 2. A VStack is as wide as its widest child. Return the x position of a
// child of the given width, for the stack's alignment. (Lesson 026)
func childX(width: CGFloat, stackWidth: CGFloat, alignment: HorizontalAlignment) -> CGFloat {
    switch alignment {
    case .leading: 0
    case .trailing: stackWidth - width
    default: (stackWidth - width) / 2 // .center
    }
}

// 3. A frame(minWidth:maxWidth:) keeps the width it is offered, but no less
// than the minimum and no more than the maximum. Return the frame's width.
// (Lesson 027)
func frameWidth(offered: CGFloat, minWidth: CGFloat, maxWidth: CGFloat) -> CGFloat {
    min(max(offered, minWidth), maxWidth)
}

// 4. In an HStack of the given width, the views take `content` points in all
// and the spacers share what is left equally. Return each spacer's width,
// never less than 0. (Lesson 028)
func spacerWidth(stack: CGFloat, content: CGFloat, spacers: Int) -> CGFloat {
    guard spacers > 0 else { return 0 }
    return max(0, (stack - content) / CGFloat(spacers))
}

// 5. Return the EdgeInsets for .padding(.horizontal, h) followed by
// .padding(.vertical, v). (Lesson 029)
func insets(horizontal h: CGFloat, vertical v: CGFloat) -> EdgeInsets {
    EdgeInsets(top: v, leading: h, bottom: v, trailing: h)
}

// 6. Return the size of a view after padding it with these insets.
// (Lesson 029)
func padded(_ size: CGSize, by insets: EdgeInsets) -> CGSize {
    CGSize(width: size.width + insets.leading + insets.trailing,
           height: size.height + insets.top + insets.bottom)
}

// 7. A screen has safe area insets at the top and bottom, and you add a bar
// with .safeAreaInset(edge: .bottom). Return the height left for the scroll
// view's visible content. (Lesson 030)
func contentHeight(screen: CGFloat, top: CGFloat, bottom: CGFloat, bar: CGFloat) -> CGFloat {
    screen - top - bottom - bar
}

// 8. A ScrollView offers its content unlimited height. Return the size it
// offers, for a scroll view of the given size and axis, as a
// ProposedViewSize: nil means unlimited. (Lesson 032)
func offeredToContent(_ size: CGSize, axis: Axis) -> ProposedViewSize {
    axis == .vertical
        ? ProposedViewSize(width: size.width, height: nil)
        : ProposedViewSize(width: nil, height: size.height)
}

// 9. A lazy stack builds only the rows that are on screen. Rows have a fixed
// height and no spacing. Return the range of row numbers (from 0) that are at
// least partly visible, for the scroll offset and viewport height, limited to
// the number of rows. (Lesson 033)
func visibleRows(offset: CGFloat, viewport: CGFloat, rowHeight: CGFloat, count: Int) -> Range<Int> {
    let first = max(0, Int((offset / rowHeight).rounded(.down)))
    let last = min(count, Int(((offset + viewport) / rowHeight).rounded(.up)))
    return first < last ? first..<last : first..<first
}

// 10. Return how many columns GridItem(.adaptive(minimum:)) fits in a width:
// as many as fit with the spacing between them, and at least one.
// (Lesson 034)
func adaptiveColumns(width: CGFloat, minimum: CGFloat, spacing: CGFloat) -> Int {
    max(1, Int(((width + spacing) / (minimum + spacing)).rounded(.down)))
}

// 11. Split items into rows of `columns` each, for a Grid of GridRows. The
// last row may be shorter. (Lesson 035)
func gridRows(_ items: [String], columns: Int) -> [[String]] {
    stride(from: 0, to: items.count, by: columns).map {
        Array(items[$0..<min($0 + columns, items.count)])
    }
}

// 12. A child's frame is given in its parent's coordinates, and the parent's
// origin on screen is known. Return the child's frame in global (screen)
// coordinates. (Lesson 036)
func globalFrame(_ frame: CGRect, parentOrigin: CGPoint) -> CGRect {
    frame.offsetBy(dx: parentOrigin.x, dy: parentOrigin.y)
}

// 13. Choose the stack axis: horizontal when the width is regular or the
// height is compact, otherwise vertical. (Lesson 037)
func stackAxis(horizontal: UserInterfaceSizeClass?, vertical: UserInterfaceSizeClass?) -> Axis {
    horizontal == .regular || vertical == .compact ? .horizontal : .vertical
}

// 14. ViewThatFits shows the first candidate whose ideal width fits the
// space, or the last one if none fits. Return its index. (Lesson 038)
func chosenView(idealWidths: [CGFloat], available: CGFloat) -> Int {
    idealWidths.firstIndex { $0 <= available } ?? idealWidths.count - 1
}

// 15. A flow layout fills rows from the left, starting a new row when the
// next item (plus spacing before it) would pass maxWidth. An item is never
// left alone in an empty row. Return the item indices in each row.
// (Lesson 039)
func flowRows(_ widths: [CGFloat], maxWidth: CGFloat, spacing: CGFloat) -> [[Int]] {
    var rows: [[Int]] = []
    var x: CGFloat = 0
    for (index, width) in widths.enumerated() {
        if let last = rows.indices.last, x + spacing + width <= maxWidth {
            rows[last].append(index)
            x += spacing + width
        } else {
            rows.append([index])
            x = width
        }
    }
    return rows
}

// 16. containerRelativeFrame(.horizontal, count:, span:, spacing:) divides
// the container into `count` columns with `spacing` between them, and makes
// the view `span` columns wide (including the gaps it covers). Return the
// width. (Lesson 040)
func relativeWidth(container: CGFloat, count: Int, span: Int, spacing: CGFloat) -> CGFloat {
    let column = (container - spacing * CGFloat(count - 1)) / CGFloat(count)
    return column * CGFloat(span) + spacing * CGFloat(span - 1)
}

// 17. With .scrollTargetBehavior(.paging), scrolling stops at whole pages.
// Return the page the scroll view settles on for an offset: the nearest one,
// from 0 to pageCount - 1. (Lesson 040)
func settledPage(offset: CGFloat, pageWidth: CGFloat, pageCount: Int) -> Int {
    min(max(0, Int((offset / pageWidth).rounded())), pageCount - 1)
}

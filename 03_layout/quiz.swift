// Quiz 3: Layout (lessons 025-040)
//
// Replace each todo() with your own code, then run: ./quiz 3
// Check just one challenge, such as number 3: ./quiz 3 3
// Worked answers: quiz_answers.swift, next to this file

import QuizSupport // todo(), check() and expect()
import SwiftUI

// 1. An HStack's width is its children's widths plus the spacing between
// each pair. Return it. (Lesson 025)
func stackWidth(_ widths: [CGFloat], spacing: CGFloat) -> CGFloat {
    todo()
}

// 2. A VStack is as wide as its widest child. Return the x position of a
// child of the given width, for the stack's alignment. (Lesson 026)
func childX(width: CGFloat, stackWidth: CGFloat, alignment: HorizontalAlignment) -> CGFloat {
    todo()
}

// 3. A frame(minWidth:maxWidth:) keeps the width it is offered, but no less
// than the minimum and no more than the maximum. Return the frame's width.
// (Lesson 027)
func frameWidth(offered: CGFloat, minWidth: CGFloat, maxWidth: CGFloat) -> CGFloat {
    todo()
}

// 4. In an HStack of the given width, the views take `content` points in all
// and the spacers share what is left equally. Return each spacer's width,
// never less than 0. (Lesson 028)
func spacerWidth(stack: CGFloat, content: CGFloat, spacers: Int) -> CGFloat {
    todo()
}

// 5. Return the EdgeInsets for .padding(.horizontal, h) followed by
// .padding(.vertical, v). (Lesson 029)
func insets(horizontal h: CGFloat, vertical v: CGFloat) -> EdgeInsets {
    todo()
}

// 6. Return the size of a view after padding it with these insets.
// (Lesson 029)
func padded(_ size: CGSize, by insets: EdgeInsets) -> CGSize {
    todo()
}

// 7. A screen has safe area insets at the top and bottom, and you add a bar
// with .safeAreaInset(edge: .bottom). Return the height left for the scroll
// view's visible content. (Lesson 030)
func contentHeight(screen: CGFloat, top: CGFloat, bottom: CGFloat, bar: CGFloat) -> CGFloat {
    todo()
}

// 8. A ScrollView offers its content unlimited height. Return the size it
// offers, for a scroll view of the given size and axis, as a
// ProposedViewSize: nil means unlimited. (Lesson 032)
func offeredToContent(_ size: CGSize, axis: Axis) -> ProposedViewSize {
    todo()
}

// 9. A lazy stack builds only the rows that are on screen. Rows have a fixed
// height and no spacing. Return the range of row numbers (from 0) that are at
// least partly visible, for the scroll offset and viewport height, limited to
// the number of rows. (Lesson 033)
func visibleRows(offset: CGFloat, viewport: CGFloat, rowHeight: CGFloat, count: Int) -> Range<Int> {
    todo()
}

// 10. Return how many columns GridItem(.adaptive(minimum:)) fits in a width:
// as many as fit with the spacing between them, and at least one.
// (Lesson 034)
func adaptiveColumns(width: CGFloat, minimum: CGFloat, spacing: CGFloat) -> Int {
    todo()
}

// 11. Split items into rows of `columns` each, for a Grid of GridRows. The
// last row may be shorter. (Lesson 035)
func gridRows(_ items: [String], columns: Int) -> [[String]] {
    todo()
}

// 12. A child's frame is given in its parent's coordinates, and the parent's
// origin on screen is known. Return the child's frame in global (screen)
// coordinates. (Lesson 036)
func globalFrame(_ frame: CGRect, parentOrigin: CGPoint) -> CGRect {
    todo()
}

// 13. Choose the stack axis: horizontal when the width is regular or the
// height is compact, otherwise vertical. (Lesson 037)
func stackAxis(horizontal: UserInterfaceSizeClass?, vertical: UserInterfaceSizeClass?) -> Axis {
    todo()
}

// 14. ViewThatFits shows the first candidate whose ideal width fits the
// space, or the last one if none fits. Return its index. (Lesson 038)
func chosenView(idealWidths: [CGFloat], available: CGFloat) -> Int {
    todo()
}

// 15. A flow layout fills rows from the left, starting a new row when the
// next item (plus spacing before it) would pass maxWidth. An item is never
// left alone in an empty row. Return the item indices in each row.
// (Lesson 039)
func flowRows(_ widths: [CGFloat], maxWidth: CGFloat, spacing: CGFloat) -> [[Int]] {
    todo()
}

// 16. containerRelativeFrame(.horizontal, count:, span:, spacing:) divides
// the container into `count` columns with `spacing` between them, and makes
// the view `span` columns wide (including the gaps it covers). Return the
// width. (Lesson 040)
func relativeWidth(container: CGFloat, count: Int, span: Int, spacing: CGFloat) -> CGFloat {
    todo()
}

// 17. With .scrollTargetBehavior(.paging), scrolling stops at whole pages.
// Return the page the scroll view settles on for an offset: the nearest one,
// from 0 to pageCount - 1. (Lesson 040)
func settledPage(offset: CGFloat, pageWidth: CGFloat, pageCount: Int) -> Int {
    todo()
}

// ---------------------------------------------------------------------------
// The checks for your answers. There is nothing to change below.
// ---------------------------------------------------------------------------

check(1, "stackWidth") {
    expect(stackWidth([40, 60, 100], spacing: 10), 220)
    expect(stackWidth([50], spacing: 8), 50)
    expect(stackWidth([], spacing: 8), 0)
}

check(2, "childX") {
    expect(childX(width: 60, stackWidth: 200, alignment: .leading), 0)
    expect(childX(width: 60, stackWidth: 200, alignment: .center), 70)
    expect(childX(width: 60, stackWidth: 200, alignment: .trailing), 140)
}

check(3, "frameWidth") {
    expect(frameWidth(offered: 393, minWidth: 100, maxWidth: 300), 300)
    expect(frameWidth(offered: 50, minWidth: 100, maxWidth: 300), 100)
    expect(frameWidth(offered: 200, minWidth: 100, maxWidth: .infinity), 200)
}

check(4, "spacerWidth") {
    expect(spacerWidth(stack: 400, content: 160, spacers: 2), 120)
    expect(spacerWidth(stack: 400, content: 100, spacers: 3), 100)
    expect(spacerWidth(stack: 100, content: 160, spacers: 1), 0)
}

check(5, "insets") {
    expect(insets(horizontal: 16, vertical: 8), EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
}

check(6, "padded") {
    expect(padded(CGSize(width: 100, height: 20), by: EdgeInsets(top: 4, leading: 10, bottom: 6, trailing: 10)),
           CGSize(width: 120, height: 30))
}

check(7, "contentHeight") {
    expect(contentHeight(screen: 852, top: 59, bottom: 34, bar: 80), 679)
}

check(8, "offeredToContent") {
    expect(offeredToContent(CGSize(width: 393, height: 700), axis: .vertical), ProposedViewSize(width: 393, height: nil))
    expect(offeredToContent(CGSize(width: 393, height: 120), axis: .horizontal), ProposedViewSize(width: nil, height: 120))
}

check(9, "visibleRows") {
    expect(visibleRows(offset: 0, viewport: 500, rowHeight: 50, count: 100), 0..<10)
    expect(visibleRows(offset: 125, viewport: 500, rowHeight: 50, count: 100), 2..<13)
    expect(visibleRows(offset: 4800, viewport: 500, rowHeight: 50, count: 100), 96..<100)
}

check(10, "adaptiveColumns") {
    expect(adaptiveColumns(width: 390, minimum: 100, spacing: 8), 3)
    expect(adaptiveColumns(width: 1024, minimum: 100, spacing: 8), 9)
    expect(adaptiveColumns(width: 80, minimum: 100, spacing: 8), 1)
}

check(11, "gridRows") {
    expect(gridRows(["1", "2", "3", "4", "5"], columns: 2), [["1", "2"], ["3", "4"], ["5"]])
    expect(gridRows(["a", "b", "c"], columns: 3), [["a", "b", "c"]])
    expect(gridRows([], columns: 3), [])
}

check(12, "globalFrame") {
    expect(globalFrame(CGRect(x: 10, y: 20, width: 50, height: 50), parentOrigin: CGPoint(x: 16, y: 100)),
           CGRect(x: 26, y: 120, width: 50, height: 50))
}

check(13, "stackAxis") {
    expect(stackAxis(horizontal: .compact, vertical: .regular), .vertical)
    expect(stackAxis(horizontal: .compact, vertical: .compact), .horizontal)
    expect(stackAxis(horizontal: .regular, vertical: .regular), .horizontal)
    expect(stackAxis(horizontal: nil, vertical: nil), .vertical)
}

check(14, "chosenView") {
    expect(chosenView(idealWidths: [320, 150, 60], available: 393), 0)
    expect(chosenView(idealWidths: [320, 150, 60], available: 200), 1)
    expect(chosenView(idealWidths: [320, 150, 60], available: 40), 2)
}

check(15, "flowRows") {
    expect(flowRows([50, 60, 70, 40], maxWidth: 150, spacing: 10), [[0, 1], [2, 3]])
    expect(flowRows([200, 30], maxWidth: 150, spacing: 10), [[0], [1]])
    expect(flowRows([40, 40, 40], maxWidth: 140, spacing: 10), [[0, 1, 2]])
    expect(flowRows([], maxWidth: 100, spacing: 10), [])
}

check(16, "relativeWidth") {
    expect(relativeWidth(container: 390, count: 1, span: 1, spacing: 0), 390)
    expect(relativeWidth(container: 390, count: 2, span: 1, spacing: 10), 190)
    expect(relativeWidth(container: 400, count: 4, span: 3, spacing: 8), 298)
}

check(17, "settledPage") {
    expect(settledPage(offset: 0, pageWidth: 390, pageCount: 5), 0)
    expect(settledPage(offset: 600, pageWidth: 390, pageCount: 5), 2)
    expect(settledPage(offset: 5000, pageWidth: 390, pageCount: 5), 4)
    expect(settledPage(offset: -80, pageWidth: 390, pageCount: 5), 0)
}

finish()

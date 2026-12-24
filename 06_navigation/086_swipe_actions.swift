// 086: Swipe actions
//
// .swipeActions adds buttons that appear when the user swipes a row sideways,
// as in Mail. By default they come from the trailing (right) edge; pass
// edge: .leading for the other side. A full swipe runs the first button. A
// button with role .destructive is red and, when it removes the row, lets
// the row slide away. .tint colours the others.
//
// Run: ./run 86

import SwiftUI

struct Mail: Identifiable {
    let id: Int
    let subject: String
    var isRead = false
    var isFlagged = false
}

public struct Lesson: View {
    public init() {}

    @State private var inbox = [
        Mail(id: 1, subject: "Lunch on Friday?"),
        Mail(id: 2, subject: "Your order has shipped", isRead: true),
        Mail(id: 3, subject: "Meeting notes"),
        Mail(id: 4, subject: "Holiday photos", isFlagged: true),
    ]

    public var body: some View {
        NavigationStack {
            List {
                Section {
                    // $inbox gives a binding to each mail, so rows can change it.
                    ForEach($inbox) { $mail in
                        HStack {
                            Circle()
                                .fill(mail.isRead ? .clear : .blue)
                                .frame(width: 10)
                            Text(mail.subject)
                            Spacer()
                            if mail.isFlagged {
                                Image(systemName: "flag.fill").foregroundStyle(.orange)
                            }
                        }
                        .swipeActions(edge: .leading) {
                            Button(mail.isRead ? "Unread" : "Read",
                                   systemImage: mail.isRead ? "envelope.badge" : "envelope.open") {
                                mail.isRead.toggle()
                            }
                            .tint(.blue)
                        }
                        .swipeActions(edge: .trailing) {
                            // The first button runs on a full swipe.
                            Button("Delete", systemImage: "trash", role: .destructive) {
                                inbox.removeAll { $0.id == mail.id }
                            }
                            Button("Flag", systemImage: "flag") {
                                mail.isFlagged.toggle()
                            }
                            .tint(.orange)
                        }
                    }
                } footer: {
                    Text("Swipe a row left or right.")
                }
            }
            .navigationTitle("Inbox")
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: add allowsFullSwipe: false to the trailing swipeActions, so
// deleting always needs a tap.

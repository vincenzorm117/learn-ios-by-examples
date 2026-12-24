// 047: @Observable models in the environment
//
// A whole model object can go into the environment too, keyed by its type:
// `.environment(cart)` at the top, `@Environment(Cart.self)` wherever it is
// needed. This saves passing it through views that don't use it. Reading a
// model that no parent provided stops the app, so use an optional
// (`Cart?.self`) where it might be missing.
//
// Run: ./run 47

import SwiftUI

@Observable
final class Cart {
    var items: [String] = []
    var note = ""
}

// Far down the tree: reads the cart from the environment.
struct CartBadge: View {
    @Environment(Cart.self) private var cart

    var body: some View {
        Label("\(cart.items.count) items", systemImage: "cart")
            .font(.title2)
    }
}

struct ShopShelf: View {
    @Environment(Cart.self) private var cart
    let products = ["Apples", "Bread", "Cheese"]

    var body: some View {
        // To make bindings, wrap the environment object in @Bindable here.
        @Bindable var cart = cart

        VStack(spacing: 12) {
            ForEach(products, id: \.self) { product in
                Button("Add \(product)") { cart.items.append(product) }
                    .buttonStyle(.bordered)
            }
            TextField("Note for the driver", text: $cart.note)
                .textFieldStyle(.roundedBorder)
        }
    }
}

// Safe where there might be no cart: the value is optional.
struct MaybeCart: View {
    @Environment(Cart.self) private var cart: Cart?

    var body: some View {
        Text(cart.map { "Cart found, note: \"\($0.note)\"" } ?? "No cart here")
            .foregroundStyle(.secondary)
    }
}

// The middle of the tree knows nothing about the cart.
struct ShopPage: View {
    var body: some View {
        VStack(spacing: 24) {
            CartBadge()
            ShopShelf()
            MaybeCart()
        }
        .padding()
    }
}

public struct Lesson: View {
    @State private var cart = Cart()

    public init() {}

    public var body: some View {
        VStack(spacing: 32) {
            ShopPage()
                .environment(cart) // every view inside can now find it

            MaybeCart() // outside: no cart was provided here
        }
    }
}

#Preview {
    Lesson()
}

// TRY IT: remove `.environment(cart)` and run again. What happens, and what
// does the message in the terminal say?

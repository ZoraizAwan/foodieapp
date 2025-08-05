import SwiftUI

struct MenuItemRow: View {
    var item: MenuItem
    var onAdd: () -> Void

    var body: some View {
        HStack {
            Text(item.name)
            Spacer()
            Text("\(item.price, specifier: "%.2f")")
            Button("Add", action: onAdd)
        }
    }
}

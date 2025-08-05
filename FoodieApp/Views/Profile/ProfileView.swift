import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationLink("Past Orders", destination: PastOrdersView())
        NavigationLink("Settings", destination: Text("Settings Page"))
    }
}

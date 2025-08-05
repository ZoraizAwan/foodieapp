import SwiftUI

struct FiltersView: View {
    @Binding var selectedCuisine: String
    var cuisines = ["All", "Chinese", "Italian", "Pakistani"]

    var body: some View {
        Picker("Cuisine", selection: $selectedCuisine) {
            ForEach(cuisines, id: \ .self) {
                Text($0)
            }
        }.pickerStyle(SegmentedPickerStyle())
    }
}

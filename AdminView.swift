import SwiftUI
import SwiftData

struct AdminView: View {
    // Sort buat tampilin data terbaru yang teratas
    @Query(sort: \ActivityItem.date, order: .reverse) var allActivities: [ActivityItem]

    var body: some View {
        List {
            // MARK: - Kopf / Header
            Section(header:
                HStack {
                    Text("User")
                        .font(.caption)
                        .bold()
                        .frame(maxWidth: .infinity, alignment: .leading)

                    Text("Aktivität")
                        .font(.caption)
                        .bold()
                        .frame(maxWidth: .infinity, alignment: .center)

                    Text("Datum")
                        .font(.caption)
                        .bold()
                        .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .foregroundColor(.primary)
                .padding(.vertical, 4)
            ) {
                // MARK: - Aktivitätenliste
                ForEach(allActivities) { activity in
                    HStack {
                        Text(activity.userName)
                            .font(.subheadline)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        Text(activity.name)
                            .font(.caption)
                            .frame(maxWidth: .infinity, alignment: .center)

                        // Menggunakan .formatted agar tampilan tanggal rapi (misal: 27.07.26, 14:00)
                        Text(activity.date.formatted(date: .numeric, time: .shortened))
                            .font(.caption2)
                            .foregroundColor(.secondary)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                }
            }
        }
        .scrollContentBackground(.hidden) // WAJIB ADA INI agar background gradasi kelihatan
        .activeLyBackground() // ViewExtension
        .navigationTitle("Admin Dashboard")
    }
}

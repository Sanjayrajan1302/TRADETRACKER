import SwiftUI

struct DashboardView: View {
    @State private var navigateToNewTradeEntry = false
    @State private var navigateToSettings = false
    @State private var navigateToReports = false
    @State private var navigateToStatistics = false

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Dashboard")
                .font(.title)
                .bold()
                .foregroundColor(.white)
                .padding(.horizontal)

            HStack(spacing: 16) {
                DashboardButton(icon: "pencil", label: "Add Journal") {
                    navigateToNewTradeEntry = true
                }
                DashboardButton(icon: "chart.bar", label: "Reports") {
                    navigateToReports = true
                }
            }
            .padding(.horizontal)

            Text("Quick Actions")
                .font(.title)
                .bold()
                .foregroundColor(.white)
                .padding(.horizontal)

            HStack(spacing: 16) {
                DashboardButton(icon: "chart.bar.doc.horizontal", label: "Statistics") {
                    navigateToStatistics = true
                }
                DashboardButton(icon: "gearshape", label: "Settings") {
                    navigateToSettings = true
                }
            }
            .padding(.horizontal)

            Spacer()

            // Navigation Links
            NavigationLink(
                destination: NewTradeEntryView()
                    .navigationBarBackButtonHidden(true),
                isActive: $navigateToNewTradeEntry
            ) { EmptyView() }.hidden()

            NavigationLink(
                destination: SettingsView()
                    .navigationBarBackButtonHidden(true),
                isActive: $navigateToSettings
            ) { EmptyView() }.hidden()

            NavigationLink(
                destination: ReportsScreen()
                    .navigationBarBackButtonHidden(true),
                isActive: $navigateToReports
            ) { EmptyView() }.hidden()

            NavigationLink(
                destination: StatisticsView()
                    .navigationBarBackButtonHidden(true),
                isActive: $navigateToStatistics
            ) { EmptyView() }.hidden()
        }
        .padding(.top)
        .background(Color.black.ignoresSafeArea())
        .preferredColorScheme(.dark)
    }
}

struct DashboardButton: View {
    let icon: String
    let label: String
    var action: (() -> Void)? = nil

    var body: some View {
        Button(action: { action?() }) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .clipShape(Circle())

                Text(label)
                    .foregroundColor(.white)
                    .font(.footnote)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.white.opacity(0.05))
            .cornerRadius(16)
        }
    }
}

#Preview {
    DashboardView()
}

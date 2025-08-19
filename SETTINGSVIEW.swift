//import SwiftUI
//import Foundation
//
//struct SettingsView: View {
//    @Binding var path: NavigationPath
//
//    @AppStorage("name") private var storedName = ""
//    @AppStorage("email") private var storedEmail = ""
//    @AppStorage("isLoggedIn") private var isLoggedIn = true
//    @Environment(\.dismiss) private var dismiss
//
//    var body: some View {
//        VStack(spacing: 16) {
//            // Back Button
//            HStack {
//                Button(action: { dismiss() }) {
//                    Image(systemName: "chevron.left")
//                        .foregroundColor(.white)
//                }
//                Spacer()
//            }
//            .padding(.leading)
//
//            // Profile
//            Button(action: {
//                path.append(DashboardDestination.profile)
//            }) {
//                SettingsRow(icon: "person", title: "Profile")
//            }
//
//            // Logout
//            Button(action: {
//                storedName = ""
//                storedEmail = ""
//                isLoggedIn = false
//                Manager.shared.userData = nil
//                UserDefaults.standard.removeObject(forKey: "name")
//                UserDefaults.standard.removeObject(forKey: "email")
//                path.removeLast(path.count) // clears stack -> RootView shows LoginView
//            }) {
//                SettingsRow(icon: "arrow.right.square", title: "Log Out")
//            }
//
//            // App Version
//            SettingsRow(icon: "info.circle", title: "App Version", subtitle: "v1.0.3", showArrow: false)
//
//            Spacer()
//        }
//        .padding()
//        .background(Color.black.ignoresSafeArea())
//        .navigationBarTitle("Settings", displayMode: .inline)
//        .navigationBarBackButtonHidden(true)
//    }
//}
//
//struct SettingsRow: View {
//    let icon: String
//    let title: String
//    var subtitle: String? = nil
//    var showArrow: Bool = true
//
//    var body: some View {
//        HStack {
//            Image(systemName: icon)
//                .foregroundColor(.white)
//                .frame(width: 24, height: 24)
//
//            VStack(alignment: .leading, spacing: 2) {
//                Text(title)
//                    .foregroundColor(.white)
//                    .font(.body)
//
//                if let subtitle = subtitle {
//                    Text(subtitle)
//                        .foregroundColor(.gray)
//                        .font(.caption)
//                }
//            }
//
//            Spacer()
//
//            if showArrow {
//                Image(systemName: "chevron.right")
//                    .foregroundColor(.gray)
//            }
//        }
//        .padding()
//        .frame(maxWidth: .infinity)
//        .background(Color(red: 0.13, green: 0.13, blue: 0.13))
//        .cornerRadius(12)
//    }
//}
//
//struct SettingsView_Previews: PreviewProvider {
//    static var previews: some View {
//        NavigationStack {
//            SettingsView(path: .constant(NavigationPath()))
//        }
//    }
//}
import SwiftUI
import Foundation

struct SettingsView: View {
    @State private var navigateToProfile = false
    @State private var navigateToLogin = false

    @AppStorage("name") private var storedName = ""
    @AppStorage("email") private var storedEmail = ""
    @AppStorage("isLoggedIn") private var isLoggedIn = true
    @Environment(\.dismiss) private var dismiss // ✅ Used for back pop animation

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Button(action:{ dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.white)
                }
                Spacer()
            }
            .padding(.leading)

            // ✅ Profile Button
            Button(action: {
                navigateToProfile = true
            }) {
                SettingsRow(icon: "person", title: "Profile")
            }

            // ✅ Logout Button
            Button(action: {
                // Clear AppStorage values
                storedName = ""
                storedEmail = ""
                isLoggedIn = false

                // Clear singleton cache
                Manager.shared.userData = nil

                // Also remove from UserDefaults
                UserDefaults.standard.removeObject(forKey: "name")
                UserDefaults.standard.removeObject(forKey: "email")

                // Navigate to login
                navigateToLogin = true
            }) {
                SettingsRow(icon: "arrow.right.square", title: "Log Out")
            }

            // ✅ App Version Info
            SettingsRow(icon: "info.circle", title: "App Version", subtitle: "v1.0.3", showArrow: false)

            Spacer()

            // ✅ Hidden NavigationLinks
            NavigationLink(destination: ProfileView().navigationBarBackButtonHidden(true),
                           isActive: $navigateToProfile) {
                EmptyView()
            }.hidden()

            NavigationLink(destination: LoginView().navigationBarBackButtonHidden(true),
                           isActive: $navigateToLogin) {
                EmptyView()
            }.hidden()
        }
        .padding()
        .background(Color.black.ignoresSafeArea())
        .navigationBarTitle("Settings", displayMode: .inline)
        .navigationBarBackButtonHidden(true)
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    var subtitle: String? = nil
    var showArrow: Bool = true

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.white)
                .frame(width: 24, height: 24)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .foregroundColor(.white)
                    .font(.body)

                if let subtitle = subtitle {
                    Text(subtitle)
                        .foregroundColor(.gray)
                        .font(.caption)
                }
            }

            Spacer()

            if showArrow {
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.13, green: 0.13, blue: 0.13))
        .cornerRadius(12)
    }
}

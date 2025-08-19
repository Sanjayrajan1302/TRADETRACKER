//import SwiftUI
//
//struct ProfileView: View {
//    @Environment(\.dismiss) private var dismiss
//    
//    @State private var navigateToSignUp = false
//    @State private var path = NavigationPath()  // <-- Added NavigationPath state
//    
//    @AppStorage("isLoggedIn") private var isLoggedIn = true
//    @AppStorage("name") private var storedName = ""
//    @AppStorage("email") private var storedEmail = ""
//
//    var body: some View {
//        NavigationStack(path: $path) {  // Use NavigationStack with path binding
//            VStack(spacing: 32) {
//                
//                // Profile Info Card
//                VStack(alignment: .leading, spacing: 24) {
//                    ProfileField(label: "Name", value: Manager.shared.userData?.name ?? "")
//                    ProfileField(label: "Email", value: Manager.shared.userData?.email ?? "")
//                }
//                .padding()
//                .background(Color(red: 0.18, green: 0.18, blue: 0.20))
//                .cornerRadius(16)
//                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
//
//                Spacer()
//
//                // Delete Account Button
//                Button(action: {
//                    deleteAccount()
//                }) {
//                    HStack {
//                        Image(systemName: "trash")
//                        Text("Delete Account")
//                    }
//                    .foregroundColor(.red)
//                    .padding(.vertical, 10)
//                }
//                .padding(.bottom, 24)
//
//                // Hidden NavigationLink to SignUpView, triggered by navigateToSignUp
//                NavigationLink(destination: SignUpView(path: $path), isActive: $navigateToSignUp) {
//                    EmptyView()
//                }
//                .hidden()
//            }
//            .padding()
//            .background(Color.black.ignoresSafeArea())
//            .navigationTitle("Profile")
//            .navigationBarTitleDisplayMode(.inline)
//            .navigationBarBackButtonHidden(true)
//            .navigationBarItems(leading:
//                Button(action: {
//                    dismiss()
//                }) {
//                    Image(systemName: "chevron.left")
//                        .foregroundColor(.white)
//                }
//            )
//        }
//    }
//    
//    private func deleteAccount() {
//        let emailToDelete = Manager.shared.userData?.email ?? storedEmail
//        
//        guard !emailToDelete.isEmpty else {
//            print("❌ No email available for deletion")
//            return
//        }
//        
//        guard let url = URL(string: "http://localhost/tradetracker/deleteaccount.php") else { return }
//        
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
//        
//        let bodyString = "email=\(emailToDelete.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")"
//        request.httpBody = bodyString.data(using: .utf8)
//        
//        URLSession.shared.dataTask(with: request) { data, response, error in
//            if let error = error {
//                print("❌ Network error:", error.localizedDescription)
//                return
//            }
//            
//            guard let data = data else {
//                print("❌ No data received from server")
//                return
//            }
//            
//            if let raw = String(data: data, encoding: .utf8) {
//                print("📦 Raw API Response:", raw)
//            }
//            
//            do {
//                let result = try JSONDecoder().decode(DeleteResponse.self, from: data)
//                if result.success {
//                    print("✅ Account deleted successfully")
//                    DispatchQueue.main.async {
//                        storedName = ""
//                        storedEmail = ""
//                        Manager.shared.userData = nil
//                        UserDefaults.standard.removeObject(forKey: "name")
//                        UserDefaults.standard.removeObject(forKey: "email")
//                        isLoggedIn = false
//                        navigateToSignUp = true // Trigger navigation to SignUpView
//                    }
//                } else {
//                    print("❌ Delete failed:", result.message)
//                }
//            } catch {
//                print("❌ JSON decode error:", error.localizedDescription)
//            }
//        }.resume()
//    }
//
//    struct DeleteResponse: Codable {
//        let success: Bool
//        let message: String
//    }
//}
//
//struct ProfileField: View {
//    let label: String
//    let value: String
//
//    var body: some View {
//        VStack(alignment: .leading, spacing: 6) {
//            Text(label)
//                .foregroundColor(.gray)
//                .font(.caption)
//            
//            Text(value)
//                .foregroundColor(.white)
//                .font(.body)
//            
//            Divider()
//                .background(Color.gray.opacity(0.4))
//        }
//    }
//}
//
//struct ProfileView_Previews: PreviewProvider {
//    static var previews: some View {
//        ProfileView()
//    }
//}

import SwiftUI

struct ProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var navigateToSignUp = false
    @AppStorage("isLoggedIn") private var isLoggedIn = true
    @AppStorage("name") private var storedName = ""
    @AppStorage("email") private var storedEmail = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {
                
                // Profile Info Card
                VStack(alignment: .leading, spacing: 24) {
                    ProfileField(label: "Name", value: Manager.shared.userData?.name ?? "")
                    ProfileField(label: "Email", value: Manager.shared.userData?.email ?? "")
                }
                .padding()
                .background(Color(red: 0.18, green: 0.18, blue: 0.20))
                .cornerRadius(16)
                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)

                Spacer()

                // Delete Account Button
                Button(action: {
                    deleteAccount()
                }) {
                    HStack {
                        Image(systemName: "trash")
                        Text("Delete Account")
                    }
                    .foregroundColor(.red)
                    .padding(.vertical, 10)
                }
                .padding(.bottom, 24)
            }
            .padding()
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .navigationBarItems(leading:
                Button(action: {
                    dismiss()
                }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.white)
                }
            )
            // ✅ Modern navigation method
            .navigationDestination(isPresented: $navigateToSignUp) {
                SignUpView()
            }
        }
    }
    
    private func deleteAccount() {
        let emailToDelete = Manager.shared.userData?.email ?? storedEmail
        
        guard !emailToDelete.isEmpty else {
            print("❌ No email available for deletion")
            return
        }
        
        guard let url = URL(string: "http://localhost/tradetracker/deleteaccount.php") else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        let bodyString = "email=\(emailToDelete.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")"
        request.httpBody = bodyString.data(using: .utf8)
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("❌ Network error:", error.localizedDescription)
                return
            }
            
            guard let data = data else {
                print("❌ No data received from server")
                return
            }
            
            if let raw = String(data: data, encoding: .utf8) {
                print("📦 Raw API Response:", raw)
            }
            
            do {
                let result = try JSONDecoder().decode(DeleteResponse.self, from: data)
                if result.success {
                    print("✅ Account deleted successfully")
                    DispatchQueue.main.async {
                        storedName = ""
                        storedEmail = ""
                        Manager.shared.userData = nil
                        UserDefaults.standard.removeObject(forKey: "name")
                        UserDefaults.standard.removeObject(forKey: "email")
                        isLoggedIn = false
                        navigateToSignUp = true // ✅ Trigger navigation
                    }
                } else {
                    print("❌ Delete failed:", result.message)
                }
            } catch {
                print("❌ JSON decode error:", error.localizedDescription)
            }
        }.resume()
    }

    struct DeleteResponse: Codable {
        let success: Bool
        let message: String
    }
}

struct ProfileField: View {
    let label: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .foregroundColor(.gray)
                .font(.caption)
            
            Text(value)
                .foregroundColor(.white)
                .font(.body)
            
            Divider()
                .background(Color.gray.opacity(0.4))
        }
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
    }
}

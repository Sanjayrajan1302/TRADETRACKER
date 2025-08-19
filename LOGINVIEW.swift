//import SwiftUI
//
//struct LoginView: View {
//    @State private var email: String = ""
//    @State private var password: String = ""
//    @State private var isPasswordVisible: Bool = false
//    @State private var errorMessage: String?
//
//    @AppStorage("userEmail") var userEmail: String = ""
//    @AppStorage("userId") var userId: Int = 0
//
//    // Path binding from parent for navigation stack
//    @Binding var path: NavigationPath
//
//    var body: some View {
//        VStack(spacing: 20) {
//            Spacer()
//
//            // Logo
//            Circle()
//                .fill(LinearGradient(gradient: Gradient(colors: [.blue, .purple]), startPoint: .topLeading, endPoint: .bottomTrailing))
//                .frame(width: 60, height: 60)
//                .overlay(
//                    Text("TT")
//                        .font(.headline)
//                        .foregroundColor(.white)
//                )
//
//            Text("Trade Tracker")
//                .font(.headline)
//                .foregroundColor(.white)
//
//            Text("Welcome back, Trader!")
//                .font(.title2)
//                .fontWeight(.bold)
//                .foregroundColor(.white)
//                .padding(.top, 10)
//
//            // Email Field
//            HStack {
//                Image(systemName: "envelope")
//                TextField("Enter your email", text: $email)
//                    .keyboardType(.emailAddress)
//                    .autocapitalization(.none)
//            }
//            .padding()
//            .background(Color(white: 0.15))
//            .cornerRadius(10)
//            .foregroundColor(.white)
//
//            // Password Field
//            HStack {
//                Image(systemName: "lock")
//                if isPasswordVisible {
//                    TextField("Enter your password", text: $password)
//                } else {
//                    SecureField("Enter your password", text: $password)
//                }
//                Button(action: {
//                    isPasswordVisible.toggle()
//                }) {
//                    Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
//                        .foregroundColor(.gray)
//                }
//            }
//            .padding()
//            .background(Color(white: 0.15))
//            .cornerRadius(10)
//            .foregroundColor(.white)
//
//            // Error Message
//            if let errorMessage = errorMessage {
//                Text(errorMessage)
//                    .foregroundColor(.red)
//                    .font(.footnote)
//            }
//
//            // Login Button
//            Button(action: {
//                loginUser()
//            }) {
//                Text("Login")
//                    .frame(maxWidth: .infinity)
//                    .padding()
//                    .background(LinearGradient(gradient: Gradient(colors: [.blue, .purple]), startPoint: .leading, endPoint: .trailing))
//                    .cornerRadius(10)
//                    .foregroundColor(.white)
//            }
//
//            // Forgot Password (Optional)
//            Button("Forgot password?") {
//                // Implement password reset if needed
//            }
//            .foregroundColor(.blue)
//            .font(.footnote)
//            .padding(.top, 8)
//
//            Spacer()
//
//            // Sign Up Navigation
//            HStack {
//                Text("Don't have an account?")
//                    .foregroundColor(.white.opacity(0.7))
//                Button("Sign up") {
//                    path.append("signup")
//                }
//                .foregroundColor(.blue)
//            }
//            .font(.footnote)
//        }
//        .padding()
//        .background(Color.black.ignoresSafeArea())
//    }
//
//    func loginUser() {
//        guard let url = URL(string: "http://localhost/tradetracker/login.php") else {
//            print("Invalid URL")
//            return
//        }
//
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        let postString = "email=\(email)&password=\(password)"
//        request.httpBody = postString.data(using: .utf8)
//        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
//
//        URLSession.shared.dataTask(with: request) { data, _, error in
//            if let error = error {
//                DispatchQueue.main.async {
//                    self.errorMessage = "Network error: \(error.localizedDescription)"
//                }
//                return
//            }
//
//            guard let data = data else {
//                DispatchQueue.main.async {
//                    self.errorMessage = "No data received from server."
//                }
//                return
//            }
//
//            do {
//                if let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
//                   let success = json["success"] as? Bool {
//                    if success, let user = json["user"] as? [String: Any],
//                       let id = user["id"] as? Int,
//                       let email = user["email"] as? String {
//
//                        DispatchQueue.main.async {
//                            self.userId = id
//                            self.userEmail = email
//                            self.errorMessage = nil
//                            // Navigate to Dashboard after successful login
//                            path.append("dashboard")
//                        }
//                    } else {
//                        DispatchQueue.main.async {
//                            self.errorMessage = json["message"] as? String ?? "Login failed."
//                        }
//                    }
//                } else {
//                    DispatchQueue.main.async {
//                        self.errorMessage = "Invalid server response."
//                    }
//                }
//            } catch {
//                DispatchQueue.main.async {
//                    self.errorMessage = "Failed to parse server response."
//                }
//            }
//        }.resume()
//    }
//}
//
//struct LoginView_Previews: PreviewProvider {
//    static var previews: some View {
//        LoginView(path: .constant(NavigationPath()))
//    }
//}
import SwiftUI

struct LoginView: View {
    @State private var email: String = "zzz@gmail.com"
    @State private var password: String = "123"
    @State private var isPasswordVisible: Bool = false
    @State private var isLoggedIn: Bool = false
    @State private var errorMessage: String?
    @State private var showSignUp: Bool = false
    
    // ✅ Store email & user ID using AppStorage
    
    @AppStorage("userEmail") var userEmail: String = ""
    @AppStorage("userId") var userId: Int = 0

    var body: some View {
      
            VStack(spacing: 20) {
                Spacer()

                // Logo
                Circle()
                    .fill(LinearGradient(gradient: Gradient(colors: [.blue, .purple]), startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 60, height: 60)
                    .overlay(
                        Text("TT")
                            .font(.headline)
                            .foregroundColor(.white)
                    )

                Text("Trade Tracker")
                    .font(.headline)
                    .foregroundColor(.white)

                Text("Welcome back, Trader!")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.top, 10)

                // Email Field
                HStack {
                    Image(systemName: "envelope")
                    TextField("Enter your email", text: $email)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                }
                .padding()
                .background(Color(white: 0.15))
                .cornerRadius(10)
                .foregroundColor(.white)

                // Password Field
                HStack {
                    Image(systemName: "lock")
                    if isPasswordVisible {
                        TextField("Enter your password", text: $password)
                    } else {
                        SecureField("Enter your password", text: $password)
                    }
                    Button(action: {
                        isPasswordVisible.toggle()
                    }) {
                        Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                            .foregroundColor(.gray)
                    }
                }
                .padding()
                .background(Color(white: 0.15))
                .cornerRadius(10)
                .foregroundColor(.white)

                // Error Message
                if let errorMessage = errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .font(.footnote)
                }

                // Login Button
                Button(action: {
                    loginUser()
                }) {
                    Text("Login")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(LinearGradient(gradient: Gradient(colors: [.blue, .purple]), startPoint: .leading, endPoint: .trailing))
                        .cornerRadius(10)
                        .foregroundColor(.white)
                }

//                // Forgot Password
//                Button("Forgot password?") {
//                    // Handle password reset
//                }
//                .foregroundColor(.blue)
//                .font(.footnote)
//                .padding(.top, 8)
//
                Spacer()

                // Sign Up
                HStack {
                    Text("Don't have an account?")
                        .foregroundColor(.white.opacity(0.7))
                    Button("Sign up") {
                        showSignUp = true
                    }
                    .foregroundColor(.blue)
                }
                .font(.footnote)

                // Navigation Links
                NavigationLink("", destination: SignUpView().navigationBarBackButtonHidden(true), isActive: $showSignUp)
                    .hidden()

                NavigationLink("", destination: DashboardView().navigationBarBackButtonHidden(true), isActive: $isLoggedIn)
                    .hidden()
            }
            .padding()
            .background(Color.black.ignoresSafeArea())
        
    }

    func loginUser() {
        guard let url = URL(string: "http://localhost/tradetracker/login.php") else {
            print("Invalid URL")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let postString = "email=\(email)&password=\(password)"
        request.httpBody = postString.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                DispatchQueue.main.async {
                    self.errorMessage = "Network error: \(error.localizedDescription)"
                }
                return
            }

            guard let data = data else {
                DispatchQueue.main.async {
                    self.errorMessage = "No data received from server."
                }
                return
            }

            do {
                let decoder = JSONDecoder()
                let loginResponse = try decoder.decode(Loginmodel.self, from: data)
                
                if loginResponse.status == "success" {
                    let user = loginResponse.data
                    
                    DispatchQueue.main.async {
                        self.userId = user.id
                        self.userEmail = user.email
                        Manager.shared.userData = UserData(
                            id: "\(user.id)",
                            name: user.name,
                            email: user.email
                        )
                        self.isLoggedIn = true
                        print("✅ Stored: \(self.userEmail)")
                    }
                } else {
                    DispatchQueue.main.async {
                        self.errorMessage = loginResponse.message
                    }
                }
                
            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = "Failed to decode server response: \(error.localizedDescription)"
                }
            }

        }.resume()
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}



struct Loginmodel: Codable {
    let status, message: String
    let data: DataClass
}

// MARK: - DataClass
struct DataClass: Codable {
    let id: Int
    let name, email: String
}

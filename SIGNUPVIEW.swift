//import SwiftUI
//
//// MARK: - SignUp View
//struct SignUpView: View {
//    @State private var fullName = ""
//    @State private var email = ""
//    @State private var password = ""
//    @State private var agreeToTerms = false
//    @State private var isPasswordVisible = false
//
//    @State private var errorMessage: String?
//    @Binding var path: NavigationPath
//   
//
//    var body: some View {
//        NavigationStack(path: $path) {
//            ZStack {
//                Color.black.edgesIgnoringSafeArea(.all)
//
//                VStack(spacing: 25) {
//                    Spacer().frame(height: 40)
//
//                    Image(systemName: "person.crop.circle.fill")
//                        .resizable()
//                        .frame(width: 60, height: 60)
//                        .foregroundColor(.green)
//
//                    Text("Trade Tracker")
//                        .font(.title2)
//                        .fontWeight(.semibold)
//                        .foregroundColor(.white)
//
//                    Text("Create Your Account")
//                        .font(.title3)
//                        .fontWeight(.medium)
//                        .foregroundColor(.white)
//                        .padding(.top, 30)
//
//                    // Input Fields
//                    Group {
//                        CustomTextField(placeholder: "Full Name", text: $fullName, systemImage: "person.fill")
//                        CustomTextField(placeholder: "Email", text: $email, systemImage: "envelope.fill")
//                        PasswordField(password: $password, isVisible: $isPasswordVisible)
//                    }
//
//                    // Terms & Conditions
//                    HStack {
//                        Button(action: { agreeToTerms.toggle() }) {
//                            Image(systemName: agreeToTerms ? "checkmark.square.fill" : "square")
//                                .foregroundColor(agreeToTerms ? .green : .gray)
//                        }
//
//                        Text("I agree to the ")
//                            .foregroundColor(.white) +
//                        Text("Terms & Conditions")
//                            .foregroundColor(.green)
//                            .underline()
//                    }
//                    .font(.footnote)
//                    .frame(maxWidth: .infinity, alignment: .leading)
//                    .padding(.horizontal)
//
//                    // Show Error Message
//                    if let error = errorMessage {
//                        Text(error)
//                            .foregroundColor(.red)
//                            .font(.footnote)
//                            .padding(.horizontal)
//                    }
//
//                    // Sign Up Button
//                    Button(action: {
//                        if agreeToTerms && !fullName.isEmpty && !email.isEmpty && !password.isEmpty {
//                            signUpUser()
//                        } else {
//                            errorMessage = "Please fill all fields and accept terms."
//                        }
//                    }) {
//                        Text("Sign Up")
//                            .foregroundColor(.black)
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.green)
//                            .cornerRadius(10)
//                    }
//                    .padding(.horizontal)
//
//                    Spacer()
//
//                    // Login Navigation
//                    HStack {
//                        Text("Already have an account?")
//                            .foregroundColor(.gray)
//                        Button(action: {
//                            path.append("login")
//                        }) {
//                            Text("Log in")
//                                .foregroundColor(.green)
//                        }
//                    }
//                    .font(.footnote)
//                    .padding(.bottom, 20)
//                }
//                .padding()
//            }
//            .navigationBarBackButtonHidden(true)
//            .navigationDestination(for: String.self) { destination in
//                if destination == "dashboard" {
//                    DashboardView(path: $path)  // <-- Pass binding here
//                        .navigationBarBackButtonHidden(true)
//                } else if destination == "login" {
//                    LoginView(path: $path)  // <-- Pass binding here
//                        .navigationBarBackButtonHidden(true)
//                }
//            }
//        }
//    }
//
//    // MARK: - Sign Up Function (API Call)
//    func signUpUser() {
//        guard let url = URL(string: "http://localhost/TRADETRACKER/signup.php") else {
//            errorMessage = "Invalid signup URL."
//            return
//        }
//
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        
//        let parameters: [String: String] = [
//            "name": fullName,
//            "email": email,
//            "password": password
//        ]
//
//        request.httpBody = parameters
//            .map { "\($0.key)=\($0.value)" }
//            .joined(separator: "&")
//            .data(using: .utf8)
//
//        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
//
//        URLSession.shared.dataTask(with: request) { data, response, error in
//            guard let data = data, error == nil else {
//                DispatchQueue.main.async {
//                    errorMessage = "Network error."
//                }
//                return
//            }
//
//            do {
//                let result = try JSONDecoder().decode(SignUpResponse.self, from: data)
//                DispatchQueue.main.async {
//                    if result.success {
//                        path.append("login") // Navigate to login screen after successful signup
//                    } else {
//                        errorMessage = result.message
//                    }
//                }
//            } catch {
//                DispatchQueue.main.async {
//                    errorMessage = "Server error or invalid response."
//                }
//            }
//        }.resume()
//    }
//}
//
//// MARK: - SignUp Response Model
//struct SignUpResponse: Codable {
//    let success: Bool
//    let message: String
//}
//
//// MARK: - Custom TextField
//struct CustomTextField: View {
//    var placeholder: String
//    @Binding var text: String
//    var systemImage: String
//
//    var body: some View {
//        HStack {
//            Image(systemName: systemImage)
//                .foregroundColor(.gray)
//            TextField(placeholder, text: $text)
//                .foregroundColor(.white)
//                .autocapitalization(.none)
//        }
//        .padding()
//        .background(Color(.systemGray6).opacity(0.1))
//        .cornerRadius(10)
//        .padding(.horizontal)
//    }
//}
//
//// MARK: - Password Field
//struct PasswordField: View {
//    @Binding var password: String
//    @Binding var isVisible: Bool
//
//    var body: some View {
//        HStack {
//            Image(systemName: "lock.fill")
//                .foregroundColor(.gray)
//
//            if isVisible {
//                TextField("Password", text: $password)
//                    .foregroundColor(.white)
//            } else {
//                SecureField("Password", text: $password)
//                    .foregroundColor(.white)
//            }
//
//            Button(action: {
//                isVisible.toggle()
//            }) {
//                Image(systemName: isVisible ? "eye.slash.fill" : "eye.fill")
//                    .foregroundColor(.gray)
//            }
//        }
//        .padding()
//        .background(Color(.systemGray6).opacity(0.1))
//        .cornerRadius(10)
//        .padding(.horizontal)
//    }
//}
//
import SwiftUI

// MARK: - SignUp View
struct SignUpView: View {
    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var agreeToTerms = false
    @State private var isPasswordVisible = false

    @State private var navigateToDashboard = false
    @State private var navigateToLogin = false

    @State private var errorMessage: String?

    var body: some View {
        
            ZStack {
                Color.black.edgesIgnoringSafeArea(.all)

                VStack(spacing: 25) {
                    Spacer().frame(height: 40)

                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 60, height: 60)
                        .foregroundColor(.green)

                    Text("Trade Tracker")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)

                    Text("Create Your Account")
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .padding(.top, 30)

                    // Input Fields
                    Group {
                        CustomTextField(placeholder: "Full Name", text: $fullName, systemImage: "person.fill")
                        CustomTextField(placeholder: "Email", text: $email, systemImage: "envelope.fill")
                        PasswordField(password: $password, isVisible: $isPasswordVisible)
                    }

                    // Terms & Conditions
                    HStack {
                        Button(action: { agreeToTerms.toggle() }) {
                            Image(systemName: agreeToTerms ? "checkmark.square.fill" : "square")
                                .foregroundColor(agreeToTerms ? .green : .gray)
                        }

                        Text("I agree to the ")
                            .foregroundColor(.white) +
                        Text("Terms & Conditions")
                            .foregroundColor(.green)
                            .underline()
                    }
                    .font(.footnote)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                    // Show Error Message
                    if let error = errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                            .font(.footnote)
                            .padding(.horizontal)
                    }

                    // Sign Up Button
                    Button(action: {
                        if agreeToTerms && !fullName.isEmpty && !email.isEmpty && !password.isEmpty {
                            signUpUser()
                        } else {
                            errorMessage = "Please fill all fields and accept terms."
                        }
                    }) {
                        Text("Sign Up")
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)

                    Spacer()

                    // Login Navigation
                    HStack {
                        Text("Already have an account?")
                            .foregroundColor(.gray)
                        Button(action: {
                            navigateToLogin = true
                        }) {
                            Text("Log in")
                                .foregroundColor(.green)
                        }
                    }
                    .font(.footnote)
                    .padding(.bottom, 20)
                }
                .padding()
            }
            .navigationBarBackButtonHidden(true) // ✅ Hides back button
            .navigationDestination(isPresented: $navigateToDashboard) {
                DashboardView()
                    .navigationBarBackButtonHidden(true) // optional for dashboard
            }
            .navigationDestination(isPresented: $navigateToLogin) {
                LoginView()
                    .navigationBarBackButtonHidden(true) // optional for login
            }
        
    }

    // MARK: - Sign Up Function (API Call)
    func signUpUser() {
        guard let url = URL(string: "http://localhost/TRADETRACKER/signup.php") else {
            errorMessage = "Invalid signup URL."
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let parameters: [String: String] = [
            "name": fullName,
            "email": email,
            "password": password
        ]

        request.httpBody = parameters
            .map { "\($0.key)=\($0.value)" }
            .joined(separator: "&")
            .data(using: .utf8)

        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data, error == nil else {
                DispatchQueue.main.async {
                    errorMessage = "Network error."
                }
                return
            }

            do {
                let result = try JSONDecoder().decode(SignUpResponse.self, from: data)
                DispatchQueue.main.async {

                    if result.success {
                        navigateToLogin = true // ✅ Go to Login instead of 
                    } else {
                        errorMessage = result.message
                    }

                }
            } catch {
                print(error)
                DispatchQueue.main.async {
                    errorMessage = "Server error or invalid response."
                }
            }
        }.resume()
    }
}

// MARK: - SignUp Response Model
struct SignUpResponse: Codable {
    let success: Bool
    let message: String
}

// MARK: - Custom TextField
struct CustomTextField: View {
    var placeholder: String
    @Binding var text: String
    var systemImage: String

    var body: some View {
        HStack {
            Image(systemName: systemImage)
                .foregroundColor(.gray)
            TextField(placeholder, text: $text)
                .foregroundColor(.white)
                .autocapitalization(.none)
        }
        .padding()
        .background(Color(.systemGray6).opacity(0.1))
        .cornerRadius(10)
        .padding(.horizontal)
    }
}

// MARK: - Password Field
struct PasswordField: View {
    @Binding var password: String
    @Binding var isVisible: Bool

    var body: some View {
        HStack {
            Image(systemName: "lock.fill")
                .foregroundColor(.gray)

            if isVisible {
                TextField("Password", text: $password)
                    .foregroundColor(.white)
            } else {
                SecureField("Password", text: $password)
                    .foregroundColor(.white)
            }

            Button(action: {
                isVisible.toggle()
            }) {
                Image(systemName: isVisible ? "eye.slash.fill" : "eye.fill")
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color(.systemGray6).opacity(0.1))
        .cornerRadius(10)
        .padding(.horizontal)
    }
}

// MARK: - Preview
struct SignUpView_Previews: PreviewProvider {
    static var previews: some View {
        SignUpView()
    }
}

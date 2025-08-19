//import SwiftUI
//import PhotosUI
//
//struct RemarksScreenshotView: View {
//    @ObservedObject var tradeModel: TradeEntryModel
//
//    @Binding var path: NavigationPath
//
//    @State private var showImagePicker = false
//    @State private var selectedUIImage: UIImage? = nil
//    @State private var selectedImage: Image? = nil
//    @State private var isSaving = false
//
//    @Environment(\.dismiss) private var dismiss
//
//    var body: some View {
//        ScrollView {
//            VStack(alignment: .leading, spacing: 24) {
//
//                // MARK: Remarks
//                Text("Remarks or Mistakes")
//                    .foregroundColor(.white)
//                    .font(.headline)
//
//                TextEditor(text: $tradeModel.remarks)
//                    .frame(height: 120)
//                    .padding()
//                    .background(Color.white.opacity(0.1))
//                    .cornerRadius(12)
//                    .foregroundColor(.white)
//
//                // MARK: Screenshot Upload
//                Text("Attach Trade Screenshot")
//                    .foregroundColor(.white)
//                    .font(.headline)
//
//                Button {
//                    showImagePicker = true
//                } label: {
//                    ZStack {
//                        RoundedRectangle(cornerRadius: 12)
//                            .stroke(Color.gray, style: StrokeStyle(lineWidth: 1, dash: [6]))
//                            .frame(height: 150)
//                            .background(Color.white.opacity(0.05))
//                            .cornerRadius(12)
//
//                        if let image = selectedImage {
//                            image
//                                .resizable()
//                                .scaledToFill()
//                                .frame(height: 150)
//                                .clipped()
//                                .cornerRadius(12)
//                        } else {
//                            VStack(spacing: 8) {
//                                Image(systemName: "camera")
//                                    .resizable()
//                                    .scaledToFit()
//                                    .frame(width: 30, height: 26)
//                                    .foregroundColor(.gray)
//                                Text("Tap to upload screenshot")
//                                    .foregroundColor(.gray)
//                                    .font(.subheadline)
//                            }
//                        }
//                    }
//                }
//
//                // MARK: Link Input
//                Text("or Add Screenshot Link")
//                    .foregroundColor(.white)
//                    .font(.headline)
//
//                TextField("Paste image URL here", text: $tradeModel.screenshotLink)
//                    .padding()
//                    .background(Color.white.opacity(0.1))
//                    .foregroundColor(.white)
//                    .cornerRadius(12)
//
//                // MARK: Buttons
//                VStack(spacing: 16) {
//
//                    // ✅ Save Button
//                    Button {
//                        isSaving = true
//                        tradeModel.saveToDatabase { success in
//                            DispatchQueue.main.async {
//                                isSaving = false
//                                if success {
//                                    print("✅ Trade saved successfully!")
//                                    // Navigate to Dashboard by resetting path
//                                    path.removeLast(path.count) // Clear path stack
//                                } else {
//                                    print("❌ Failed to save trade")
//                                }
//                            }
//                        }
//                    } label: {
//                        HStack {
//                            if isSaving {
//                                ProgressView()
//                                    .tint(.white)
//                            }
//                            Text(isSaving ? "Saving..." : "Save")
//                                .frame(maxWidth: .infinity)
//                                .padding()
//                                .background(Color.red)
//                                .foregroundColor(.white)
//                                .cornerRadius(24)
//                        }
//                    }
//                    .disabled(isSaving)
//
//                    // ✅ Back Button
//                    Button {
//                        dismiss() // Go back in navigation stack
//                    } label: {
//                        Text("Back")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(Color.gray.opacity(0.4))
//                            .foregroundColor(.white)
//                            .cornerRadius(24)
//                    }
//
//                    // ✅ Cancel Button
//                    Button {
//                        // Cancel and go to Dashboard
//                        path.removeLast(path.count) // Clear navigation stack
//                    } label: {
//                        Text("Cancel")
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .overlay(
//                                RoundedRectangle(cornerRadius: 24)
//                                    .stroke(Color.white, lineWidth: 1)
//                            )
//                    }
//                }
//            }
//            .padding()
//        }
//        .sheet(isPresented: $showImagePicker) {
//            ImagePicker(selectedImage: $selectedUIImage) { uiImage in
//                if let uiImage = uiImage {
//                    self.selectedImage = Image(uiImage: uiImage)
//                }
//            }
//        }
//        .background(Color.black.ignoresSafeArea())
//        .preferredColorScheme(.dark)
//        .navigationBarBackButtonHidden(true)
//    }
//}
//
//// MARK: - Preview
//struct RemarksScreenshotView_Previews: PreviewProvider {
//    static var previews: some View {
//        // Provide dummy path binding for preview
//        RemarksScreenshotView(tradeModel: TradeEntryModel(), path: .constant(NavigationPath()))
//    }
//}
import SwiftUI
import PhotosUI

struct RemarksScreenshotView: View {
    @ObservedObject var tradeModel: TradeEntryModel

    @State private var showImagePicker = false
    @State private var selectedUIImage: UIImage? = nil
    @State private var selectedImage: Image? = nil

    @State private var navigateToDashboard = false
    @State private var navigateToTradeReflection = false

   
    
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // MARK: Remarks
                Text("Remarks or Mistakes")
                    .foregroundColor(.white)
                    .font(.headline)

                TextEditor(text: $tradeModel.remarks)
                    .frame(height: 120)
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(12)
                    .foregroundColor(.white)

                // MARK: Screenshot Upload
                Text("Attach Trade Screenshot")
                    .foregroundColor(.white)
                    .font(.headline)

                Button(action: {
                    showImagePicker = true
                }) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray, style: StrokeStyle(lineWidth: 1, dash: [6]))
                            .frame(height: 150)
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(12)

                        if let image = selectedImage {
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(height: 150)
                                .clipped()
                                .cornerRadius(12)
                        } else {
                            VStack(spacing: 8) {
                                Image(systemName: "camera")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 30, height: 26)
                                    .foregroundColor(.gray)
                                Text("Tap to upload screenshot")
                                    .foregroundColor(.gray)
                                    .font(.subheadline)
                            }
                        }
                    }
                }

//                // MARK: Link Input
//                Text("or Add Screenshot Link")
//                    .foregroundColor(.white)
//                    .font(.headline)
//
//                TextField("Paste image URL here", text: $tradeModel.screenshotLink)
//                    .padding()
//                    .background(Color.white.opacity(0.1))
//                    .foregroundColor(.white)
//                    .cornerRadius(12)

                // MARK: Buttons
                VStack(spacing: 16) {

                    // ✅ Save Button
                    Button {
                       
//                        tradeModel.saveToDatabase { success in
//                            DispatchQueue.main.async {
//                                isSaving = false
//                                if success {
//                                    print("✅ Trade saved successfully!")
//                                    navigateToDashboard = true
//                                } else {
//                                    print("❌ Failed to save trade")
//                                }
//                            }
                        
                        
                        tradeModel.uploadTradeWithScreenshot(email: Manager.shared.userData?.email ?? "", symbol:tradeModel.symbol, entryPrice: tradeModel.entryPrice, exitPrice: tradeModel.exitPrice, profitLoss: Double(tradeModel.profitLoss) ?? 0.0, buySell:tradeModel.buyOrSell, strategy: tradeModel.strategy, positionSize: Int(tradeModel.positionSize) ?? 0, exitReason: tradeModel.exitReason, rrr: tradeModel.rrr, remarks: tradeModel.remarks, screenshot: selectedUIImage) { result in
                            switch result {
                            case .success(let response):
                                print("✅ Upload Success: \(response)")
                                navigateToDashboard = true
                            case .failure(let error):
                                print("❌ Upload Failed: \(error.localizedDescription)")
                            }
                        }
                       
                        
                    } label: {
                        HStack {
                            if tradeModel.isSaving {
                                ProgressView()
                                    .tint(.white)
                                
                            }
                            Text(tradeModel.isSaving ? "Saving..." : "Save")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.red)
                                .foregroundColor(.white)
                                .cornerRadius(24)
                        }
                    }
                    .disabled(tradeModel.isSaving)

                    // ✅ Back Button
                    Button {
                      //  navigateToTradeReflection = true
                        dismiss()
                    } label: {
                        Text("Back")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.gray.opacity(0.4))
                            .foregroundColor(.white)
                            .cornerRadius(24)
                    }

                    // ✅ Cancel Button
                    Button {
                        navigateToDashboard = true
                    } label: {
                        Text("Cancel")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 24)
                                    .stroke(Color.white, lineWidth: 1)
                            )
                    }
                }

                // MARK: Navigation Links
                NavigationLink(
                    destination: DashboardView().navigationBarBackButtonHidden(true),
                    isActive: $navigateToDashboard
                ) {
                    EmptyView()
                }

//                NavigationLink(
//                    destination: TradeReflectionView(tradeModel: tradeModel).navigationBarBackButtonHidden(true),
//                    isActive: $navigateToTradeReflection
//                ) {
//                    EmptyView()
//                }
            }
            .padding()
        }
        .navigationDestination(isPresented: $navigateToTradeReflection, destination: {
           DashboardView()
           
        })
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(selectedImage: $selectedUIImage) { uiImage in
                if let uiImage = uiImage {
                    self.selectedImage = Image(uiImage: uiImage)
                }
            }
        }
        .background(Color.black.ignoresSafeArea())
        .preferredColorScheme(.dark)
        .navigationBarBackButtonHidden(true) // ✅ Correct placement
    }
}

// MARK: - Preview
struct RemarksScreenshotView_Previews: PreviewProvider {
    static var previews: some View {
        RemarksScreenshotView(tradeModel: TradeEntryModel())
    }
}

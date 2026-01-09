//
//  ContentView.swift
//  OnboardingProcess
//
//  Created by Manyuchi, Carrington C on 2025/08/11.
//

import SwiftUI

struct OnboardingScreen: View {
    @State private var currentPage = 0

    var body: some View {
        TabView(selection: $currentPage) {
            OnboardingPage(
                imageName: "transact_logo", // Replace with actual asset name
                title: "Transact",
                description: "",
                backgroundColor: Color.blue
            ).tag(0)

            OnboardingPage(
                imageName: "handshake_illustration", // Replace with actual asset name
                title: "Connect effortlessly, transfer seamlessly.",
                description: "Your phone number is your key to a world of convenient money transactions."
            ).tag(1)

            OnboardingPage(
                imageName: "piggybank_security", // Replace with actual asset name
                title: "Unlock the power of simplicity.",
                description: "Your phone number, your gateway to secure and swift money transfers."
            ).tag(2)

            OnboardingPage(
                imageName: "currency_symbols", // Replace with actual asset name
                title: "Streamline your financial journey.",
                description: "Use your phone number to send and receive money, hassle-free."
            ).tag(3)

            OnboardingPage(
                imageName: "financial_freedom", // Replace with actual asset name
                title: "Empower your digits.",
                description: "Your phone number becomes your personal account for swift and secure money exchanges.",
                showButton: true
            ).tag(4)
        }
        .ignoresSafeArea()
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
    }
}

struct OnboardingPage: View {
    var imageName: String
    var title: String
    var description: String
    var backgroundColor: Color = Color.white
    var showButton: Bool = false

    var body: some View {
        ZStack {
            backgroundColor
                .edgesIgnoringSafeArea(.all)

            VStack(spacing: 20) {
                Spacer()
                Image(imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 250)

                Text(title)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                if !description.isEmpty {
                    Text(description)
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }

                Spacer()

                if showButton {
                    Button(action: {
                        // Handle navigation to main app
                    }) {
                        Text("Get Started")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                            .padding(.horizontal)
                    }
                }

                Spacer()
            }
        }
    }
}

#Preview {
    OnboardingScreen()
}

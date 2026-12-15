//
//  SettingView.swift
//  Remember Colors
//
//  Created by Josi Salehi on 29.04.25.
//

import SwiftUI
import SwiftData


struct SettingView: View {
    
    @State private var atmungszeit = false
    @State private var isVibrationLocked = false
    
    // Vibration
    @EnvironmentObject var vibrationManager: SettingsManager
    
    // Navigation
    @State private var startPressed = false
    @State private var navigateToContentView = false
    @State private var showCredits = false
    
    let columns = [
            GridItem(.flexible()),
            GridItem(.flexible())
        ]

    
    var body: some View {
        ZStack {
            if navigateToContentView {
                StartUI()
                    .transition(.move(edge: .trailing))
                    .zIndex(1)
            }
            
            VStack(spacing: 20) {
                Text("Settings")
                    .modifier(TitleStyle())
                    .padding(.top, 60)
                    .padding(.bottom, 60)
                
                
                LazyVGrid(columns: columns, spacing: 30) {
                    if let reviewURL = URL(string: "https://apps.apple.com/app/id6745429094?action=write-review") {
                        Link("Bewerten", destination: reviewURL)
                            .buttonStyle(rateSettingButton())
                    }

                    Button("Credits") {
                        showCredits = true
                    }
                    .buttonStyle(creditsSettingButton())
                }
                .padding(.top, 20)
                
                HStack(spacing: 20) {
                    
                    Button("VIBRATION") {
                        SettingsManager.shared.vibrationEnabled.toggle()
                    }
                    .buttonStyle(vibrationSettingButton(isVibrationLocked: !SettingsManager.shared.vibrationEnabled))
                }
                .padding(.bottom, 10)
                
                
                VStack(spacing: 20) {
                    HapticTestView()
                        .padding(.horizontal)

                    if let privacyURL = URL(string: "https://portfolio.drive-sync.de/remember-colors/datenschutz") {
                        Link(destination: privacyURL) {
                            Label("Datenschutz", systemImage: "hand.raised")
                                .font(.subheadline)
                                .frame(minHeight: 44)
                        }
                    }

                    Button("") {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            startPressed = true
                        }
                        // Verzögerung und dann Navigation zu ContentView
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            withAnimation {
                                navigateToContentView = true
                            }
                        }
                    }
                    .buttonStyle(backButton())
                }
                
                Spacer()
            }
            .opacity(startPressed ? 0 : 1) // Buttons und Text blenden aus, wenn Start gedrückt
            .offset(y: startPressed ? -UIScreen.main.bounds.height : 0) // Gleiten nach oben
            .animation(.easeInOut(duration: 0.5), value: startPressed)
        }
        .zIndex(startPressed ? 0 : 1) // UI nach außen gleiten lassen
        .edgesIgnoringSafeArea(.all)
        .sheet(isPresented: $showCredits) {
            Credits()
        }
    }
}

#Preview {
    SettingView()
}


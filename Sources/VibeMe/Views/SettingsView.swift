import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var themeManager: ThemeManager

    var body: some View {
        NavigationView {
            ZStack {
                // Background gradient
                LinearGradient(
                    colors: themeManager.backgroundColors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                List {
                    Section {
                        VStack(alignment: .leading, spacing: 16) {
                            HStack {
                                Image(systemName: "moon.fill")
                                    .font(.system(size: 20))
                                    .foregroundColor(.pink)
                                    .frame(width: 32)

                                Text("Theme")
                                    .font(.system(size: 17, weight: .medium))

                                Spacer()

                                Picker("", selection: Binding(
                                    get: { themeManager.currentTheme },
                                    set: { themeManager.selectedTheme = $0.rawValue }
                                )) {
                                    ForEach(AppTheme.allCases, id: \.self) { theme in
                                        Text(theme.rawValue).tag(theme)
                                    }
                                }
                                .pickerStyle(.segmented)
                                .frame(width: 150)
                            }
                        }
                        .padding(.vertical, 8)
                    } header: {
                        Text("Appearance")
                    }
                    .listRowBackground(themeManager.cardBackground)

                    Section {
                        HStack {
                            Image(systemName: "info.circle.fill")
                                .font(.system(size: 20))
                                .foregroundColor(.pink)
                                .frame(width: 32)

                            VStack(alignment: .leading, spacing: 4) {
                                Text("VibeMe")
                                    .font(.system(size: 17, weight: .semibold))
                                Text("Massage & Relaxation")
                                    .font(.system(size: 14))
                                    .foregroundColor(.secondary)
                            }

                            Spacer()

                            Text("Version 1.0")
                                .font(.system(size: 14))
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 8)
                    } header: {
                        Text("About")
                    }
                    .listRowBackground(themeManager.cardBackground)

                    Section {
                        VStack(alignment: .leading, spacing: 12) {
                            Label("Fully Offline", systemImage: "wifi.slash")
                            Label("No Data Collection", systemImage: "hand.raised.fill")
                            Label("Health & Wellness", systemImage: "heart.fill")
                        }
                        .font(.system(size: 15))
                        .foregroundColor(.secondary)
                        .padding(.vertical, 4)
                    } header: {
                        Text("Privacy")
                    } footer: {
                        Text("VibeMe works completely offline and collects no personal data.")
                            .font(.system(size: 13))
                    }
                    .listRowBackground(themeManager.cardBackground)
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .foregroundColor(.pink)
                }
            }
        }
    }
}

#Preview {
    SettingsView()
        .environmentObject(ThemeManager())
}

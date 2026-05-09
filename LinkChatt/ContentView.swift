import SwiftUI

struct ContentView: View {
    @State private var showCreateAccount = false
    @State private var showLogin = false
    @State private var showApple = false
    @State private var showGoogle = false

    var body: some View {
        ZStack {
            Image("background")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            LinearGradient(
                colors: [
                    Color.black.opacity(0.10),
                    Color.black.opacity(0.35),
                    Color.black.opacity(0.75)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                Image("messenger")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 385)
                    .shadow(color: Color(red: 0.45, green: 0.25, blue: 1.0).opacity(0.75), radius: 22)
                    .shadow(color: Color(red: 0.65, green: 0.30, blue: 1.0).opacity(0.35), radius: 55)
                    .padding(.top, 10)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Bienvenido a")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)

                    Text("LinkChatt.")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(Color(red: 0.45, green: 0.25, blue: 1.0))
                        .shadow(color: Color(red: 0.45, green: 0.25, blue: 1.0).opacity(0.85), radius: 12)
                        .shadow(color: Color(red: 0.60, green: 0.30, blue: 1.0).opacity(0.45), radius: 30)

                    Text("Conecta con personas que piensan como tú.")
                        .font(.system(size: 16))
                        .foregroundColor(.gray)
                        .lineSpacing(4)
                        .padding(.top, 10)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 34)
                .padding(.top, -20)

                Spacer()

                VStack(spacing: 14) {
                    Button {
                        showCreateAccount = true
                    } label: {
                        HStack {
                            Image(systemName: "person.badge.plus")
                                .font(.system(size: 20, weight: .medium))

                            Spacer()

                            Text("Crear cuenta")
                                .font(.system(size: 18, weight: .semibold))

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.system(size: 16, weight: .semibold))
                        }
                        .padding(.horizontal, 22)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(
                            LinearGradient(
                                colors: [
                                    Color(red: 0.25, green: 0.35, blue: 1.0),
                                    Color(red: 0.55, green: 0.22, blue: 1.0)
                                ],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .foregroundColor(.white)
                        .cornerRadius(16)
                        .shadow(color: Color(red: 0.45, green: 0.25, blue: 1.0).opacity(0.45), radius: 16, y: 6)
                    }

                    Button {
                        showLogin = true
                    } label: {
                        HStack {
                            Image(systemName: "arrow.right.to.line.compact")
                                .font(.system(size: 20, weight: .medium))

                            Spacer()

                            Text("Iniciar sesión")
                                .font(.system(size: 18, weight: .semibold))

                            Spacer()

                            Color.clear.frame(width: 20)
                        }
                        .padding(.horizontal, 22)
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color.white.opacity(0.10))
                        .foregroundColor(.white)
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.08), lineWidth: 1)
                        )
                    }

                    HStack {
                        Rectangle()
                            .frame(height: 0.5)
                            .foregroundColor(.gray.opacity(0.35))

                        Text("o continúa con")
                            .foregroundColor(.gray)
                            .font(.system(size: 14))
                            .fixedSize()

                        Rectangle()
                            .frame(height: 0.5)
                            .foregroundColor(.gray.opacity(0.35))
                    }
                    .padding(.top, 16)

                    HStack(spacing: 36) {
                        Button {
                            showApple = true
                        } label: {
                            SocialButton(icon: "applelogo", label: "Apple")
                        }

                        Button {
                            showGoogle = true
                        } label: {
                            SocialButton(icon: "google", label: "Google")
                        }

                        SocialButton(icon: "envelope", label: "Email")
                    }
                    .padding(.top, 10)
                }
                .padding(.horizontal, 34)
                .padding(.bottom, 34)
            }
        }
        .sheet(isPresented: $showCreateAccount) {
            CreateAccountView()
        }
        .sheet(isPresented: $showLogin) {
            LoginView()
        }
        .sheet(isPresented: $showApple) {
            AppleSignInView()
        }
        .sheet(isPresented: $showGoogle) {
            GoogleSignInView()
        }
    }
}

struct SocialButton: View {
    var icon: String
    var label: String

    var body: some View {
        VStack(spacing: 6) {
            Circle()
                .stroke(
                    LinearGradient(
                        colors: [
                            Color(red: 0.45, green: 0.25, blue: 1.0).opacity(0.45),
                            Color(red: 0.65, green: 0.35, blue: 1.0).opacity(0.28)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1.3
                )
                .background(
                    Circle()
                        .fill(Color(red: 0.45, green: 0.25, blue: 1.0).opacity(0.04))
                        .blur(radius: 8)
                )
                .shadow(color: Color(red: 0.45, green: 0.25, blue: 1.0).opacity(0.20), radius: 8)
                .frame(width: 64, height: 64)
                .overlay {
                    if icon == "google" {
                        Image("google")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 42, height: 42)
                    } else {
                        Image(systemName: icon)
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                    }
                }

            Text(label)
                .font(.system(size: 11))
                .foregroundColor(.gray)
        }
    }
}

#Preview {
    ContentView()
}

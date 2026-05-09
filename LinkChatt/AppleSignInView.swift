import SwiftUI
import AuthenticationServices

struct AppleSignInView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var showHome = false

    private let purple = Color(
        red: 0.45,
        green: 0.25,
        blue: 1.0
    )

    var body: some View {

        ZStack {

            // BACKGROUND
            Image("background")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            // DARK OVERLAY
            LinearGradient(
                colors: [
                    Color.black.opacity(0.35),
                    Color.black.opacity(0.55),
                    Color.black.opacity(0.82)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // EXTRA NEON GLOW
            Circle()
                .fill(
                    Color(
                        red: 0.55,
                        green: 0.25,
                        blue: 1.0
                    )
                    .opacity(0.22)
                )
                .frame(width: 360, height: 360)
                .blur(radius: 90)

            VStack(spacing: 0) {

                // BACK BUTTON
                HStack {

                    Button {

                        dismiss()

                    } label: {

                        Image(systemName: "chevron.left")
                            .font(
                                .system(
                                    size: 20,
                                    weight: .bold
                                )
                            )
                            .foregroundColor(.white)
                            .frame(width: 44, height: 44)
                            .background(
                                Color.white.opacity(0.10)
                            )
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(
                                        Color.white.opacity(0.12),
                                        lineWidth: 1
                                    )
                            )
                    }

                    Spacer()
                }
                .padding(.horizontal, 28)
                .padding(.top, 62)

                Spacer()

                // APPLE LOGO
                Image(systemName: "applelogo")
                    .font(
                        .system(
                            size: 180,
                            weight: .regular
                        )
                    )
                    .foregroundColor(.white)

                    .shadow(
                        color: purple.opacity(0.95),
                        radius: 30
                    )

                    .shadow(
                        color: purple.opacity(0.55),
                        radius: 70
                    )

                    .shadow(
                        color: purple.opacity(0.35),
                        radius: 120
                    )

                // TITLE
                Text("Continuar con Apple")
                    .font(
                        .system(
                            size: 32,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.white)
                    .padding(.top, 60)

                // SUBTITLE
                Text("Inicia sesión de forma segura sin compartir tu\ncorreo real.")
                    .font(
                        .system(
                            size: 18,
                            weight: .medium
                        )
                    )
                    .foregroundColor(
                        .white.opacity(0.68)
                    )
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.top, 14)

                // REAL APPLE SIGN IN
                SignInWithAppleButton(
                    .signIn,

                    onRequest: { request in

                        request.requestedScopes = [
                            .fullName,
                            .email
                        ]
                    },

                    onCompletion: { result in

                        switch result {

                        case .success:

                            showHome = true

                        case .failure(let error):

                            print(
                                "Apple Login Error:",
                                error.localizedDescription
                            )
                        }
                    }
                )
                .signInWithAppleButtonStyle(.white)
                .frame(height: 64)
                .cornerRadius(16)
                .padding(.horizontal, 34)
                .padding(.top, 72)

                .shadow(
                    color: .white.opacity(0.18),
                    radius: 14
                )

                // FALLBACK
                Button {

                    dismiss()

                } label: {

                    Text("¿Problemas? Usar correo manualmente")
                        .font(
                            .system(
                                size: 16,
                                weight: .semibold
                            )
                        )
                        .foregroundColor(purple)
                }
                .padding(.top, 28)

                Spacer()

                // FOOTER
                Text("Al continuar, aceptas nuestros Términos y Política\nde Privacidad")
                    .font(.system(size: 13))
                    .foregroundColor(
                        .white.opacity(0.35)
                    )
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 34)
            }
        }

        // HOME
        .fullScreenCover(isPresented: $showHome) {

            HomeView()
        }
    }
}

#Preview {

    AppleSignInView()
}

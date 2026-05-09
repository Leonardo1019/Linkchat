import SwiftUI

struct GoogleSignInView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var showHome = false

    private let purple = Color(
        red: 0.45,
        green: 0.25,
        blue: 1.0
    )

    var body: some View {

        ZStack {

            Image("background")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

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

                Image("google")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 180, height: 180)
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

                Text("Continuar con Google")
                    .font(
                        .system(
                            size: 32,
                            weight: .bold
                        )
                    )
                    .foregroundColor(.white)
                    .padding(.top, 60)

                Text("Inicia sesión rápidamente usando tu\ncuenta de Google.")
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

                Button {

                    showHome = true

                } label: {

                    HStack(spacing: 12) {

                        Image("google")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 26, height: 26)

                        Text("Entrar con Google")
                            .font(
                                .system(
                                    size: 18,
                                    weight: .semibold
                                )
                            )
                            .foregroundColor(.black)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 64)
                    .background(Color.white)
                    .cornerRadius(16)
                    .padding(.horizontal, 34)
                    .padding(.top, 72)
                    .shadow(
                        color: .white.opacity(0.18),
                        radius: 14
                    )
                }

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

                Text("Al continuar, aceptas nuestros Términos y Política\nde Privacidad")
                    .font(.system(size: 13))
                    .foregroundColor(
                        .white.opacity(0.35)
                    )
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 34)
            }
        }
        .fullScreenCover(isPresented: $showHome) {

            HomeView()
        }
    }
}

#Preview {

    GoogleSignInView()
}

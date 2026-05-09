import SwiftUI

struct LoginView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showPassword: Bool = false
    @State private var showHome = false

    @FocusState private var focusedField: Field?

    private let purple = Color(red: 0.45, green: 0.25, blue: 1.0)

    enum Field {
        case email
        case password
    }

    var body: some View {

        NavigationStack {
            ZStack {

                Image("background")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()

                LinearGradient(
                    colors: [
                        Color.black.opacity(0.55),
                        Color.black.opacity(0.78)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView(showsIndicators: false) {

                    VStack(spacing: 0) {

                        HStack {
                            Button {
                                dismiss()
                            } label: {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.white)
                                    .frame(width: 44, height: 44)
                                    .background(Color.white.opacity(0.08))
                                    .clipShape(Circle())
                            }

                            Spacer()
                        }
                        .padding(.horizontal, 26)
                        .padding(.top, 54)

                        Image("security")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 220)
                            .shadow(color: purple.opacity(0.95), radius: 8)
                            .shadow(color: purple.opacity(0.80), radius: 20)
                            .shadow(color: purple.opacity(0.45), radius: 50)
                            .padding(.top, 16)

                        VStack(alignment: .leading, spacing: 6) {
                            HStack(spacing: 8) {
                                Text("Bienvenido de")
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundColor(.white)

                                Text("nuevo")
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundColor(purple)
                                    .shadow(color: purple.opacity(0.8), radius: 10)
                                    .shadow(color: purple.opacity(0.4), radius: 25)
                            }

                            Text("Inicia sesión para continuar en LinkChatt.")
                                .font(.system(size: 15))
                                .foregroundColor(.white.opacity(0.72))
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 34)
                        .padding(.top, 16)

                        VStack(spacing: 20) {

                            VStack(alignment: .leading, spacing: 8) {
                                Text("Email")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.white)

                                HStack(spacing: 12) {
                                    Image(systemName: "envelope")
                                        .font(.system(size: 16))
                                        .foregroundColor(purple)
                                        .frame(width: 20)

                                    TextField(
                                        "",
                                        text: $email,
                                        prompt: Text("Ingresa tu email")
                                            .foregroundColor(.white.opacity(0.45))
                                    )
                                    .font(.system(size: 16))
                                    .foregroundColor(.white)
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                                    .autocorrectionDisabled()
                                    .focused($focusedField, equals: .email)
                                    .submitLabel(.next)
                                    .onSubmit {
                                        focusedField = .password
                                    }
                                }
                                .padding(.horizontal, 16)
                                .frame(height: 54)
                                .background(Color.white.opacity(0.07))
                                .cornerRadius(14)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(
                                            focusedField == .email
                                            ? purple.opacity(0.8)
                                            : purple.opacity(0.3),
                                            lineWidth: 1
                                        )
                                )
                            }

                            VStack(alignment: .leading, spacing: 8) {
                                Text("Contraseña")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.white)

                                HStack(spacing: 12) {
                                    Image(systemName: "lock")
                                        .font(.system(size: 16))
                                        .foregroundColor(purple)
                                        .frame(width: 20)

                                    Group {
                                        if showPassword {
                                            TextField(
                                                "",
                                                text: $password,
                                                prompt: Text("Ingresa tu contraseña")
                                                    .foregroundColor(.white.opacity(0.45))
                                            )
                                        } else {
                                            SecureField(
                                                "",
                                                text: $password,
                                                prompt: Text("Ingresa tu contraseña")
                                                    .foregroundColor(.white.opacity(0.45))
                                            )
                                        }
                                    }
                                    .font(.system(size: 16))
                                    .foregroundColor(.white)
                                    .autocapitalization(.none)
                                    .autocorrectionDisabled()
                                    .focused($focusedField, equals: .password)

                                    Button {
                                        showPassword.toggle()
                                    } label: {
                                        Image(systemName: showPassword ? "eye.slash" : "eye")
                                            .font(.system(size: 16))
                                            .foregroundColor(.white.opacity(0.5))
                                    }
                                }
                                .padding(.horizontal, 16)
                                .frame(height: 54)
                                .background(Color.white.opacity(0.07))
                                .cornerRadius(14)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 14)
                                        .stroke(
                                            focusedField == .password
                                            ? purple.opacity(0.8)
                                            : purple.opacity(0.3),
                                            lineWidth: 1
                                        )
                                )
                            }

                            HStack {
                                Spacer()

                                Button {

                                } label: {
                                    Text("¿Olvidaste tu contraseña?")
                                        .font(.system(size: 14))
                                        .foregroundColor(Color(red: 0.55, green: 0.35, blue: 1.0))
                                }
                            }
                            .padding(.top, -6)
                        }
                        .padding(.horizontal, 34)
                        .padding(.top, 20)

                        Button {
                            showHome = true
                        } label: {
                            HStack {
                                Spacer()

                                Text("Iniciar sesión")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.white)

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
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
                            .cornerRadius(16)
                            .shadow(color: purple.opacity(0.5), radius: 12, y: 4)
                        }
                        .padding(.horizontal, 34)
                        .padding(.top, 28)
                        .padding(.bottom, 50)
                    }
                }
                .scrollDismissesKeyboard(.interactively)
            }
            .navigationDestination(isPresented: $showHome) {
                HomeView()
                    .navigationBarBackButtonHidden(true)
            }
        }
    }
}

#Preview {
    LoginView()
}

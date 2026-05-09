import SwiftUI

private let purple = Color(red: 0.69, green: 0.17, blue: 1.0)
private let bg = Color(red: 0.015, green: 0.015, blue: 0.045)
private let muted = Color(red: 0.62, green: 0.61, blue: 0.67)

private let neonPink = Color(red: 1.0, green: 0.18, blue: 0.72)
private let neonBlue = Color(red: 0.00, green: 0.72, blue: 1.0)
private let neonGreen = Color(red: 0.05, green: 1.0, blue: 0.28)
private let neonOrange = Color(red: 1.0, green: 0.55, blue: 0.00)
private let neonYellow = Color(red: 1.0, green: 0.92, blue: 0.00)
private let neonIndigo = Color(red: 0.25, green: 0.28, blue: 1.0)

struct Chat: Identifiable {
    let id = UUID()
    let name: String
    let message: String
    let sub: String?
    let time: String
    let unread: Int?
    let group: Bool
    let accentSub: Bool
    let event: Bool
    let neon: Color
}

let chats: [Chat] = [
    Chat(name: "María García", message: "¿Nos vemos hoy? 😊", sub: nil, time: "9:30 AM", unread: 2, group: false, accentSub: false, event: false, neon: purple),
    Chat(name: "Familia", message: "Cena lista ❤️", sub: "Mamá: No olviden traer postre", time: "8:15 AM", unread: 1, group: true, accentSub: false, event: false, neon: neonBlue),
    Chat(name: "Carlos", message: "Te envié lo que pediste", sub: nil, time: "Ayer", unread: nil, group: false, accentSub: false, event: false, neon: neonGreen),
    Chat(name: "Valentina", message: "Jajajajaja 😂", sub: nil, time: "Ayer", unread: nil, group: false, accentSub: false, event: false, neon: neonOrange),
    Chat(name: "Grupo de amigos", message: "Plan para el finde?", sub: "Laura: ¿Qué les parece ir al cine?", time: "Ayer", unread: 5, group: true, accentSub: true, event: false, neon: neonPink),
    Chat(name: "Juan Pablo", message: "Ok, gracias!", sub: nil, time: "2 días", unread: nil, group: false, accentSub: false, event: false, neon: neonIndigo),
    Chat(name: "Trabajo", message: "Reunión mañana 10am", sub: "Mañana, 10:00 AM", time: "3 días", unread: nil, group: false, accentSub: false, event: true, neon: neonYellow)
]

struct ChatsView: View {
    @State private var search = ""

    var body: some View {
        ZStack {
            Image("background")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            LinearGradient(
                colors: [
                    Color.black.opacity(0.62),
                    bg.opacity(0.88),
                    Color.black.opacity(0.86)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    HeaderView()
                        .padding(.top, 10)
                        .padding(.horizontal, 22)
                        .padding(.bottom, 12)

                    SearchBar(text: $search)
                        .padding(.horizontal, 22)
                        .padding(.bottom, 12)

                    FilterBar()
                        .padding(.horizontal, 22)
                        .padding(.bottom, 14)

                    LazyVStack(spacing: 7) {
                        ForEach(chats) { chat in
                            ChatRow(chat: chat)
                                .padding(.horizontal, 22)
                        }
                    }

                    Spacer()
                        .frame(height: 92)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

struct HeaderView: View {
    var body: some View {
        HStack {
            HStack(spacing: 10) {
                Text("Chats")
                    .font(.system(size: 35, weight: .heavy))
                    .foregroundStyle(.white)
                    .shadow(color: .white.opacity(0.25), radius: 8)

                Text("✦")
                    .font(.system(size: 25, weight: .bold))
                    .foregroundStyle(purple)
                    .shadow(color: purple.opacity(0.8), radius: 8)
            }

            Spacer()

            HStack(spacing: 12) {
                TopButton(icon: "camera", color: neonBlue)
                TopButton(icon: "square.and.pencil", color: neonPink)
            }
        }
    }
}

struct TopButton: View {
    let icon: String
    let color: Color

    var body: some View {
        Image(systemName: icon)
            .font(.system(size: 22, weight: .semibold))
            .foregroundStyle(color)
            .frame(width: 54, height: 54)
            .background(Circle().fill(color.opacity(0.12)))
            .overlay(Circle().stroke(color.opacity(0.75), lineWidth: 1.2))
            .shadow(color: color.opacity(0.55), radius: 12)
            .shadow(color: color.opacity(0.28), radius: 22)
    }
}

struct SearchBar: View {
    @Binding var text: String

    var body: some View {
        HStack(spacing: 13) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 22, weight: .medium))
                .foregroundStyle(muted)

            TextField("Buscar", text: $text)
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(.white)
                .tint(purple)
        }
        .padding(.horizontal, 18)
        .frame(height: 40)
        .background(Capsule().fill(Color.white.opacity(0.052)))
        .overlay(Capsule().stroke(Color.white.opacity(0.09), lineWidth: 1))
    }
}

struct FilterBar: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(title: "Todos", icon: "message.fill", color: purple, active: true)
                FilterChip(title: "No leídos", icon: "circle.fill", color: neonBlue, active: false)
                FilterChip(title: "Favoritos", icon: "star", color: neonYellow, active: false)
                FilterChip(title: "Silenciados", icon: "bell.slash", color: purple, active: false)
            }
        }
    }
}

struct FilterChip: View {
    let title: String
    let icon: String
    let color: Color
    let active: Bool

    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: icon)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(active ? color : color.opacity(0.85))
                .shadow(color: active ? color.opacity(0.45) : .clear, radius: 5)

            Text(title)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(active ? .white.opacity(0.92) : muted)
        }
        .padding(.horizontal, 12)
        .frame(height: 20)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(active ? color.opacity(0.16) : Color.white.opacity(0.012))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14)
                .stroke(active ? color.opacity(0.75) : Color.white.opacity(0.10), lineWidth: 1)
        )
        .shadow(color: active ? color.opacity(0.22) : .clear, radius: 8)
    }
}

struct ChatRow: View {
    let chat: Chat

    var body: some View {
        ZStack(alignment: .topTrailing) {
            HStack(alignment: .center, spacing: 12) {
                AvatarView(group: chat.group, neon: chat.neon)

                VStack(alignment: .leading, spacing: 3) {
                    Text(chat.name)
                        .font(.system(size: 16, weight: .heavy))
                        .foregroundStyle(.white)
                        .lineLimit(1)

                    Text(chat.message)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(muted)
                        .lineLimit(1)

                    if let sub = chat.sub {
                        HStack(spacing: 5) {
                            if chat.event {
                                Image(systemName: "calendar")
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundStyle(chat.neon)
                            }

                            Text(sub)
                                .font(.system(size: 12, weight: .regular))
                                .foregroundStyle(chat.accentSub ? chat.neon : muted)
                                .lineLimit(1)
                        }
                    }
                }

                Spacer()

                VStack {
                    Spacer()

                    Text(chat.time)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(muted)

                    Spacer()
                }
                .frame(width: 64)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 12)
            .frame(height: 72)
            .background(
                RoundedRectangle(cornerRadius: 17)
                    .fill(
                        LinearGradient(
                            colors: [
                                chat.neon.opacity(0.11),
                                Color.white.opacity(0.014),
                                Color.black.opacity(0.20)
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 17)
                    .stroke(chat.neon.opacity(0.35), lineWidth: 1)
            )
            .shadow(color: chat.neon.opacity(0.12), radius: 7)

            if let unread = chat.unread {
                Text("\(unread)")
                    .font(.system(size: 11, weight: .heavy))
                    .foregroundStyle(.white)
                    .frame(width: 21, height: 21)
                    .background(Circle().fill(chat.neon))
                    .shadow(color: chat.neon.opacity(0.65), radius: 7)
                    .padding(.top, 7)
                    .padding(.trailing, 9)
            }
        }
    }
}

struct AvatarView: View {
    let group: Bool
    let neon: Color

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [
                            neon.opacity(0.68),
                            Color.black.opacity(0.28)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 50, height: 50)
                .overlay(Circle().stroke(neon.opacity(0.85), lineWidth: 1))
                .shadow(color: neon.opacity(0.30), radius: 8)
                .overlay {
                    Image(systemName: group ? "person.3.fill" : "person.fill")
                        .font(.system(size: group ? 22 : 24, weight: .bold))
                        .foregroundStyle(.white)
                }

            Circle()
                .fill(Color(red: 0.00, green: 0.78, blue: 0.42))
                .frame(width: 13, height: 13)
                .overlay(Circle().stroke(bg, lineWidth: 2.2))
                .offset(x: -4, y: -4)
        }
    }
}

#Preview {
    ChatsView()
}

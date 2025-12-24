import SwiftUI

struct UsersScreen: View {
    let users: [User]
    let selectedUserId: Int?
    let onSelect: (User) -> Void

    var body: some View {
        NavigationStack {
            List {
                ForEach(users) { user in
                    Button {
                        onSelect(user)
                    } label: {
                        HStack(spacing: 12) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(title(for: user))
                                    .foregroundStyle(.white.opacity(0.95))
                                if let username = user.username, !username.isEmpty {
                                    Text(username)
                                        .foregroundStyle(.white.opacity(0.6))
                                        .font(.footnote)
                                }
                            }
                            Spacer()
                            if user.id == selectedUserId {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.white.opacity(0.8))
                            }
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .listRowBackground(Color.black.opacity(0.2))
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.black)
            .navigationTitle("Пользователи")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func title(for user: User) -> String {
        if let username = user.username, !username.isEmpty {
            return "\(user.name) (\(username))"
        }
        return user.name
    }
}

#Preview {
    UsersScreen(users: [User(id: 1, name: "Leanne Graham", username: "Bret")], selectedUserId: 1, onSelect: { _ in })
        .preferredColorScheme(.dark)
}



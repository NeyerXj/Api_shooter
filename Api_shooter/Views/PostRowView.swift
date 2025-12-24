import SwiftUI

struct PostRowView: View {
    let post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(post.title)
                .font(.headline)
                .foregroundStyle(.white.opacity(0.95))
                .lineLimit(2)
            Text(post.body)
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.65))
                .lineLimit(3)
        }
        .padding(.vertical, 8)
    }
}



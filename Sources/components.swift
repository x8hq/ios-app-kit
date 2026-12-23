import SwiftUI

struct screen_view<Content: View>: View {
    @ViewBuilder let content: () -> Content

    var body: some View {
        ZStack {
            palette.bg.ignoresSafeArea()
            content()
                .padding(.horizontal, 24)
                .padding(.vertical, 8)
                .frame(maxWidth: 640)
        }
        .preferredColorScheme(.dark)
        .dynamicTypeSize(...DynamicTypeSize.accessibility1)
    }
}

struct flat_button_style: ButtonStyle {
    // A busy button keeps its full colour, it shows a spinner instead.
    var busy = false

    func makeBody(configuration: Configuration) -> some View {
        flat_button_view(label: configuration.label, pressed: configuration.isPressed, busy: busy)
    }
}

struct flat_button_view: View {
    let label: ButtonStyleConfiguration.Label
    let pressed: Bool
    let busy: Bool
    @Environment(\.isEnabled) private var enabled

    var body: some View {
        label
            .contentShape(Rectangle())
            .opacity(!enabled && !busy ? 0.5 : (pressed ? 0.7 : 1))
    }
}

func _00300_label(_ text: String) -> some View {
    Text(text)
        .font(_00012_mono_bold(11))
        .tracking(2)
        .foregroundStyle(palette.muted)
        .frame(maxWidth: .infinity, alignment: .leading)
}

func _00301_chip(_ label: String, selected: Bool, action: @escaping () -> Void) -> some View {
    Button(action: action) {
        Text(label)
            .font(_00012_mono_bold(12))
            .tracking(2)
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            .foregroundStyle(selected ? palette.bg : palette.gold)
            .padding(.horizontal, 4)
            .frame(maxWidth: .infinity, minHeight: 36)
            .background(selected ? palette.gold : palette.card)
            .overlay(Rectangle().stroke(selected ? palette.gold : palette.line, lineWidth: 2))
    }
    .buttonStyle(flat_button_style())
    .accessibilityAddTraits(selected ? [.isSelected] : [])
}

func _00302_outline(_ icon: String, _ label: String) -> some View {
    HStack(spacing: 8) {
        _00309_icon(icon, 14)
        Text(label)
            .font(_00012_mono_bold(12))
            .tracking(1)
            .lineLimit(1)
            .minimumScaleFactor(0.5)
    }
    .foregroundStyle(palette.gold)
    .padding(.horizontal, 4)
    .frame(maxWidth: .infinity, minHeight: 48)
    ._00308_card(palette.gold)
}

func _00303_primary(_ icon: String, _ label: String, busy: Bool) -> some View {
    HStack(spacing: 12) {
        if busy {
            spinner_view()
        } else {
            _00309_icon(icon, 16)
        }
        Text(label)
            .font(_00012_mono_bold(16))
            .tracking(2)
            .lineLimit(1)
            .minimumScaleFactor(0.5)
    }
    .foregroundStyle(palette.bg)
    .padding(.horizontal, 8)
    .frame(maxWidth: .infinity, minHeight: 56)
    .background(busy ? palette.gold_dim : palette.gold)
}

func _00304_hint(_ text: String) -> some View {
    Text(text)
        .font(_00011_mono(12))
        .foregroundStyle(palette.muted)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        ._00308_card()
}

func _00306_header(_ icon: String, _ title: String, _ hint: String) -> some View {
    VStack(spacing: 8) {
        _00309_icon(icon, 28)
            .foregroundStyle(palette.gold)
        Text(title)
            .font(_00012_mono_bold(24))
            .tracking(4)
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            .foregroundStyle(palette.gold)
            .accessibilityAddTraits(.isHeader)
        Text(hint)
            .font(_00011_mono(12))
            .foregroundStyle(palette.muted)
            .multilineTextAlignment(.center)
    }
    .frame(maxWidth: .infinity)
    .padding(.top, 8)
}

func _00307_stage(_ text: String) -> some View {
    HStack(spacing: 8) {
        spinner_view().foregroundStyle(palette.gold)
        Text(text).font(_00011_mono(12)).foregroundStyle(palette.muted)
    }
    .frame(minHeight: 24)
}

extension View {
    func _00308_card(_ border: Color = palette.line) -> some View {
        background(palette.card)
            .overlay(Rectangle().stroke(border, lineWidth: 2))
    }
}

// VoiceOver skips the icons: the text next to one, or a label on the button, says what it is.
func _00309_icon(_ icon: String, _ size: CGFloat) -> some View {
    Text(icon)
        .font(_00013_icon(size))
        .accessibilityHidden(true)
}

struct field_view: View {
    let label: String
    @Binding var text: String
    var secret = false
    var placeholder = ""

    var body: some View {
        VStack(spacing: 8) {
            _00300_label(label).accessibilityHidden(true)
            Group {
                if secret {
                    SecureField("", text: $text, prompt: Text(placeholder).foregroundColor(palette.muted))
                } else {
                    TextField("", text: $text, prompt: Text(placeholder).foregroundColor(palette.muted))
                }
            }
            .font(_00011_mono(14))
            .foregroundStyle(palette.text)
            .tint(palette.gold)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .accessibilityLabel(label)
            .padding(.horizontal, 12)
            .frame(minHeight: 48)
            ._00308_card()
        }
    }
}

struct row_view: View {
    let icon: String
    var color = palette.gold
    let title: String
    var detail = ""
    var one_line = true

    var body: some View {
        HStack(alignment: one_line ? .center : .top, spacing: 12) {
            _00309_icon(icon, 16)
                .foregroundStyle(color)
                .frame(width: 24)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(_00012_mono_bold(13))
                    .foregroundStyle(palette.text)
                    .lineLimit(one_line ? 1 : nil)
                    .truncationMode(.middle)
                if !detail.isEmpty {
                    Text(detail)
                        .font(_00011_mono(11))
                        .foregroundStyle(palette.muted)
                        .lineLimit(one_line ? 1 : nil)
                }
            }
            Spacer(minLength: 0)
        }
        .padding(12)
        .contentShape(Rectangle())
    }
}

struct banner: Identifiable {
    let id = UUID()
    let ok: Bool
    let text: String
}

struct banner_view: View {
    let note: banner
    let close: () -> Void

    var body: some View {
        Button(action: close) {
            HStack(alignment: .top, spacing: 12) {
                _00309_icon(note.ok ? "\u{f00c}" : "\u{f06a}", 14)
                    .foregroundStyle(note.ok ? palette.gold : palette.red)
                    .frame(width: 16)
                Text(note.text)
                    .font(_00011_mono(12))
                    .foregroundStyle(palette.text)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                _00309_icon("\u{f00d}", 14)
                    .foregroundStyle(palette.muted)
            }
            .padding(12)
            ._00308_card(note.ok ? palette.line : palette.red)
        }
        .buttonStyle(flat_button_style())
        .accessibilityLabel(note.ok ? note.text : "Error: \(note.text)")
        .accessibilityHint("Closes this message")
    }
}

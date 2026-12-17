module ApplicationHelper
  AVATAR_COLORS = %w[bg-teal-700 bg-indigo-600 bg-amber-600 bg-rose-600 bg-sky-700].freeze

  ROLE_STYLES = {
    owner: ["Owner",    "bg-brand-soft text-brand-dark"],
    edit:  ["Can edit", "bg-amber-50 text-amber-800"],
    view:  ["Can view", "bg-slate-100 text-slate-700"]
  }.freeze

  def avatar(user, size: "h-8 w-8 text-xs")
    initials = user.name.to_s.split.map { |part| part[0] }.first(2).join.upcase
    color = AVATAR_COLORS[user.id % AVATAR_COLORS.size]
    content_tag :span, initials, title: user.name,
      class: "inline-flex #{size} shrink-0 items-center justify-center rounded-full font-semibold text-white #{color}"
  end

  def role_badge(role)
    label, style = ROLE_STYLES.fetch(role.to_sym)
    content_tag :span, label, class: "rounded-full px-2.5 py-0.5 text-xs font-medium #{style}"
  end
end

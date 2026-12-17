alice = User.find_or_create_by!(email: "alice@example.com") { |u| u.name = "Alice" }
bob   = User.find_or_create_by!(email: "bob@example.com")   { |u| u.name = "Bob" }
User.find_or_create_by!(email: "carol@example.com") { |u| u.name = "Carol" }

doc = alice.documents.find_or_create_by!(title: "Welcome to DocsApp") do |d|
  d.content = "<h1>Welcome</h1><p>This document is owned by Alice.</p>"
end

DocumentShare.find_or_create_by!(document: doc, user: bob) { |s| s.permission = "edit" }

puts "Seeded #{User.count} users, #{Document.count} documents, #{DocumentShare.count} shares"
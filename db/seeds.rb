# Create initial user with temporary password
# The must_change_password flag is set to true so the user will be
# prompted to create a NIST-compliant password on first login
user = User.find_or_initialize_by(username: "jermaine")
user.password = "vpn123"
user.password_confirmation = "vpn123"
user.must_change_password = true
user.security_question = "What is the name of your first pet?"
user.security_answer = "buddy"

# Skip NIST validation for the initial seed password
user.save!(validate: false)

puts "Seed user created: jermaine (password: vpn123, must change on login)"
puts "Security question: What is the name of your first pet? (answer: buddy)"

module Mutations
  class Login < GraphQL::Schema::Mutation
    description "Login with email and password"

    argument :email, String, required: true
    argument :password, String, required: true

    field :key, String, null: true
    field :user, Types::UserType, null: true

    def resolve(email:, password:)
      user = User.find_by(email: email)&.authenticate(password)
      raise GraphQL::ExecutionError, "Invalid email or password" unless user

      session = user.sessions.create!
      { key: session.key, user: user }
    end
  end
end


# Welcome to GraphiQL
#
# GraphiQL is an in-browser tool for writing, validating, and
# testing GraphQL queries.
#
# Type queries into this side of the screen, and you will see intelligent
# typeaheads aware of the current GraphQL type schema and live syntax and
# validation errors highlighted within the text.
#
# GraphQL queries typically start with a "{" character. Lines that starts
# with a # are ignored.
#
# An example GraphQL query might look like:
#
#     {
#       field(arg: "value") {
#         subField
#       }
#     }
#
# Keyboard shortcuts:
#
#  Prettify Query:  Shift-Ctrl-P (or press the prettify button above)
#
#       Run Query:  Ctrl-Enter (or press the play button above)
#
#   Auto Complete:  Ctrl-Space (or just start typing)
#

# query {
#   users {
#     id
#     full_name
#     role
#   }
# }

# mutation{
#   login(email: "admin@example.com", password: "password") {
#     key
#     user {id role}
#   }
# }

# mutation {
#   create_user(user: {
#     email: "bob@example.com"
#     password: "password"
#     role: 2
#     first_name: "Bob"
#     last_name: "Test"
#     street: "Calle 2"
#     number: 10
#     city: "San Jose"
#     postcode: 12345
#     country: "CR"
#   }) {
#   	id
#     email
#     role
#   }
# }

# query {
#   user(id: 2) {
#     email
#     role
# 	}
# }

# mutation {
#   logout
# }

# query {
#   current_user {
#     id
#   }
# }
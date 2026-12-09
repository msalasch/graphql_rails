module Mutations
  class Logout < GraphQL::Schema::Mutation
    description "Logout the current session"

    type Boolean

    def resolve
      raise GraphQL::ExecutionError, "Not logged in" unless context[:current_session]

      context[:current_session].destroy
      true
    end
  end
end

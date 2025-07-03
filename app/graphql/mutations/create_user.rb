# frozen_string_literal: true

module Mutations
  class CreateUser < BaseMutation
    # For creating a user.
    # Input fields - name, email, password
    argument :name, String, required: true
    argument :email, String, required: true
    argument :password, String, required: true

    # Return type
    type Types::UserType

    def resolve(name:, email:, password:)
      user = User.new(name: name, email: email, password: password)

      if user.save
        user
      else
        #error handling
        GraphQL::ExecutionError.new(user.errors.full_messages.join(", "))
      end
    rescue StandardError => e
      # Handle any other standard exceptions
      GraphQL::ExecutionError.new("An error occurred: #{e.message}")
    end
  end
end

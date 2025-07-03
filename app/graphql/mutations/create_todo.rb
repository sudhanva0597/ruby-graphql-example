# frozen_string_literal: true

module Mutations
  class CreateTodo < BaseMutation
    # TODO: define return fields
    # field :post, Types::PostType, null: false

    # TODO: define arguments
    # argument :name, String, required: true

    # TODO: define resolve method
    # def resolve(name:)
    #   { post: ... }
    # end
    # For creating a todo.
    # Input fields - title, user_id, due_by
    argument :title, String, required: true
    argument :user_id, Integer, required: true
    argument :due_by, GraphQL::Types::ISO8601DateTime, required: false

    type Types::TodoType
    def resolve(title:, user_id:, due_by: nil)
      todo = Todo.new(title: title, user_id: user_id, due_by: due_by)

      if todo.save
        todo
      else
        # Error handling
        GraphQL::ExecutionError.new(todo.errors.full_messages.join(", "))
      end
    rescue StandardError => e
      # Handle any other standard exceptions
      GraphQL::ExecutionError.new("An error occurred: #{e.message}")
    end
  end
end

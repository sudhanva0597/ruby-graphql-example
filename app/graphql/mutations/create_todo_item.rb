# frozen_string_literal: true

module Mutations
  class CreateTodoItem < BaseMutation
    # TODO: define return fields
    # field :post, Types::PostType, null: false

    # TODO: define arguments
    # argument :name, String, required: true

    # TODO: define resolve method
    # def resolve(name:)
    #   { post: ... }
    # end
    # For creating a todo item.
    # Input fields - content, done, due_by, todo_id
    argument :content, String, required: true
    argument :done, Boolean, required: false, default_value: false
    argument :due_by, GraphQL::Types::ISO8601DateTime, required: false
    argument :todo_id, Integer, required: true

    # Return type
    type Types::TodoItemType

    def resolve(content:, done: false, due_by: nil, todo_id:)
      todo_item = TodoItem.new(content: content, done: done, due_by: due_by, todo_id: todo_id)

      if todo_item.save
        todo_item
      else
        # Error handling
        GraphQL::ExecutionError.new(todo_item.errors.full_messages.join(", "))
      end
    rescue StandardError => e
      # Handle any other standard exceptions
      GraphQL::ExecutionError.new("An error occurred: #{e.message}")
    end
  end
end

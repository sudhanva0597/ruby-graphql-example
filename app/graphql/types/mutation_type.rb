# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    field :create_todo_item, mutation: Mutations::CreateTodoItem
    field :create_todo, mutation: Mutations::CreateTodo
    field :create_user, mutation: Mutations::CreateUser
    # TODO: remove me
    field :test_field, String, null: false,
      description: "An example field added by the generator"
    def test_field
      "Hello World"
    end
  end
end

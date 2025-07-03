# frozen_string_literal: true

module Types
  class TodoItemType < Types::BaseObject
    field :id, ID, null: false
    field :content, String
    field :done, Boolean
    field :due_by, GraphQL::Types::ISO8601DateTime
    field :todo_id, Integer, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :updated_at, GraphQL::Types::ISO8601DateTime, null: false
    field :todo, Types::TodoType, null: true
  end
end

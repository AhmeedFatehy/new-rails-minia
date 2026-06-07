# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

User.find_or_create_by!(name: "Alice", age: 30)
User.find_or_create_by!(name: "Bob", age: 25)
Editor.find_or_create_by!(name: "Charlie")
Editor.find_or_create_by!(name: "Dave")
Post.find_or_create_by!(title: "First Post", content: "This is the first post.", user_id: User.find_by(name: "Alice").id)
Post.find_or_create_by!(title: "Second Post", content: "This is the second post.", user_id: User.find_by(name: "Bob").id)
Post.find_or_create_by!(title: "Third Post", content: "This is the third post.", user_id: User.find_by(name: "Alice").id)
PostEditor.find_or_create_by!(post_id: Post.find_by(title: "First Post").id, editor_id: Editor.find_by(name: "Charlie").id)
PostEditor.find_or_create_by!(post_id: Post.find_by(title: "Second Post").id, editor_id: Editor.find_by(name: "Dave").id)
PostEditor.find_or_create_by!(post_id: Post.find_by(title: "Third Post").id, editor_id: Editor.find_by(name: "Charlie").id)
PostEditor.find_or_create_by!(post_id: Post.find_by(title: "Third Post").id, editor_id: Editor.find_by(name: "Dave").id)
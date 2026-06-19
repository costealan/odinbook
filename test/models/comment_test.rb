require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "a comment cannot be created without a post and without a user" do
    comment = Comment.create(content: "a" * 30)
    assert_equal false, comment.persisted?
  end

  test "a comment cannot be created without a post, but with a user" do
    user = User.create(email: "cool_duck@mail.com", password: "123456")
    comment = user.comments.create(content: "a" * 30)
    assert_equal false, comment.persisted?
  end

  test "if a comment is shorter than 2 characters it has an error message" do
    comment = Comment.create(content: "a")
    assert_includes comment.errors[:content], "content is too short (minimum is 2 characters)"
  end

  test "if a comment is longer than 150 characters it has an error message" do
    comment = Comment.create(content: "a" * 151)
    assert_includes comment.errors[:content], "content is too long (maximum is 150 characters)"
  end

  test "a comment can be created in a post with a user and with the right conditions" do
    user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = user.posts.create(title: "a" * 15, content: "a" * 200)
    comment = post.comments.create(user_id: user.id, content: "a" * 100)
    assert_equal true, comment.persisted?
  end
end

require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "a post cannot be created without a user" do
    post = Post.create(title: "a valid title", content: "this is quality content")
     assert_equal false, post.persisted?
  end
   test "can't create a post without a title" do
    post = Post.create(title: nil, content: "testing posts for new users!")
    assert_equal false, post.persisted?
  end

  test "cant create a post with a title but no content" do
    post = Post.create(title: "this post is only a title", content: nil)
    assert_equal false, post.persisted?
  end

  test "when theres no title there is a message error" do
    post = Post.create(title: nil, content: "this is a post with no title")
    assert_includes post.errors[:title], "title is too short (minimum is 3 characters)"
  end

  test "when title with less than 3 characters there is a message error" do
    post = Post.create(title: "a ", content: "this is a post with no title")
    assert_includes post.errors[:title], "title is too short (minimum is 3 characters)"
  end

    test "when title that is too over 300 characters is a message error" do
    post = Post.create(title: "a" * 301, content: "this is a post with a title that is too big")
    assert_includes post.errors[:title], "title is too long (maximum is 300 characters)"
  end

  test "when content that is less than 3 characters there is a message error" do
    post = Post.create(title: "appropiate size title", content: "")
    assert_includes post.errors[:content], "content is too short (minimum is 3 characters)"
  end
  test "when content that is over 10,000 characters there is a message error" do
    post = Post.create(title: "appropiate size title", content: "a" * 10001)
    assert_includes post.errors[:content], "content is too long (maximum is 10,000 characters)"
  end
end

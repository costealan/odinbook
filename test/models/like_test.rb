require "test_helper"

class LikeTest < ActiveSupport::TestCase
  test "a like cannot exist without a user" do
    like = Like.create
    assert_equal false, like.persisted?
  end

  test "a user can like their own post" do
    user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = user.posts.create(title: "sad post", content: "only cool duck likes this post :(")
    assert_empty post.likes
    post.likes.create(user_id: user.id)
    assert_not_empty post.likes
  end
  test "a user can like a post from another user" do
    creator = User.create(email: "cool_duck@mail.com", password: "123456")
    user = User.create(email: "joedoe@mail.com", password: "123456")
    post = creator.posts.create(title: "sad post", content: "only cool duck likes this post :(")
    assert_empty post.likes
    post.likes.create(user_id: user.id)
    assert_not_empty post.likes
  end
  test "a user cant like twice a post" do
    user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = user.posts.create(title: "sad post", content: "only cool duck likes this post :(")
    assert_empty post.likes
    post.likes.create(user_id: user.id)
    assert_equal 1,  post.likes.length
    post.likes.create(user_id: user.id)
    post.reload
    assert_equal 1,  post.likes.length
  end

  test " a user can like their own comment" do
    user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = user.posts.create(title: "a" * 15, content: "a" * 200)
    comment = post.comments.create(user_id: user.id, content: "a" * 100)
    assert_empty comment.likes
    comment.likes.create(user_id: user.id)
    assert_equal 1, comment.likes.length
  end
  test " a user cant like their own comment twice" do
    user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = user.posts.create(title: "a" * 15, content: "a" * 200)
    comment = post.comments.create(user_id: user.id, content: "a" * 100)
    assert_empty comment.likes
    comment.likes.create(user_id: user.id)
    assert_equal 1, comment.likes.length
    comment.likes.create(user_id: user.id)
    comment.reload
    assert_equal 1, comment.likes.length
  end
end

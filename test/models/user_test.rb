require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup
    @user1 = users(:user_001)
    @user2 = users(:user_002)
  end
  test "when a user is created they have 0 followed_users" do
    new_user = User.create(email: "testing@mail.com", password: "123456")
    assert_empty new_user.followed_users
  end
  test "when a user is created they have 0 followers" do
    new_user = User.create(email: "testing@mail.com", password: "123456")
    assert_empty new_user.followers
  end

  test "when a user sends a request and it is pending, their followed_users does not increase" do
    # the following comes from the follows fixture
    assert_empty @user1.followed_users
  end
  test "when a user receives a request and it is pending, their followers does not increase" do
    # the follower comes from the follows fixture
    assert_empty @user2.followers
  end

  test "when a user receives a request their incoming pending request increaes by 1" do
    assert_equal 1, @user2.incoming_pending_users.length
  end
  test "when a user sends a request their outgoing pending request increaes by 1" do
    assert_equal 1, @user1.outgoing_pending_user.length
  end

  test "when a user receives a request and accepts it their followers increases by 1 and their incoming pending requests decreases by 1" do
    original_request = @user2.incoming_pending_users
    assert_equal 1, original_request.length
    assert_empty @user2.followers
    # user 2 accepts the request sent by user 1
    @user2.incoming_follow_requests.find_by(follower_id: @user1.id, followed_id: @user2.id).accepted_status!
    @user2.reload
    assert_empty @user2.incoming_pending_users
    assert_equal original_request, @user2.followers
  end

  test "when a user sends a request and its accepted their follows increases by 1 and their outgoing pending requests decrease by 1" do
    original_request = @user1.outgoing_pending_user
    assert_equal 1, original_request.length
    assert_empty @user1.followed_users
    # user 2 accepts the request sent by user 1
    follows(:one).accepted_status!
    @user1.reload
    assert_empty @user1.outgoing_pending_user
    assert_equal original_request, @user1.followed_users
  end

  test "a user can only have one pending or accepted request at a time" do
    assert_equal 1, @user1.outgoing_pending_user.length
    @user1.outgoing_follow_requests.create(followed_id: @user2.id, follower_id: @user1.id)
     assert_equal 1, @user1.outgoing_pending_user.length
  end

  test "a user cant receive a request from a user who has an accepted request" do
    follows(:one).accepted_status!
    assert_equal 1, @user2.followers.length
    @user1.outgoing_follow_requests.create(followed_id: @user2.id, follower_id: @user1.id)
    assert_empty @user2.incoming_follow_requests
  end

  test "when an outgoing pending request is declined it dissapears from outgoing requests" do
    original_request = follows(:one)
    follows(:one).declined_status!
    assert_empty @user1.outgoing_follow_requests
    assert_includes @user1.declined_outgoing_requests, original_request
  end
  test "when an incoming pending request is declined it dissapears from incoming requests and gets added to declined" do
    original_request = follows(:one)
    follows(:one).declined_status!
    assert_empty @user2.incoming_follow_requests
    assert_includes @user2.declined_incoming_request, original_request
  end

  test "when a user is made they have a profile" do
    new_user = User.create(email: "testing@mail.com", password: "123456")
    assert_not_nil new_user.profile
  end

  test "when a user makes a profile it has a default name that is their email tag before the @" do
    new_user = User.create(email: "cool_duck@mail.com", password: "123456")
    assert_equal "cool_duck", new_user.profile.name
  end

  test "when a user is created they have 0 posts" do
     new_user = User.create(email: "cool_duck@mail.com", password: "123456")
     assert_empty new_user.posts
  end

  test "a user can create a post" do
    new_user = User.create(email: "cool_duck@mail.com", password: "123456")
    new_user.posts.build(title: "first post", content: "testing posts for new users!")
    assert_equal 1, new_user.posts.length
  end
  test "a user can't create a post without a title" do
    new_user = User.create(email: "cool_duck@mail.com", password: "123456")
    new_user.posts.create(title: nil, content: "testing posts for new users!")
    new_user.reload
    assert_empty new_user.posts
  end

  test "a user cant create a post with a title but no content" do
    new_user = User.create(email: "cool_duck@mail.com", password: "123456")
    new_user.posts.create(title: "this post is only a title", content: nil)
    new_user.reload
    assert_empty new_user.posts
  end

  test "when the user doesn't write a title there is a message error" do
    new_user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = new_user.posts.create(title: nil, content: "this is a post with no title")
    assert_includes post.errors[:title], "title is too short (minimum is 3 characters)"
  end

  test "when the user writes a title with less than 3 characters there is a message error" do
    new_user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = new_user.posts.create(title: "a ", content: "this is a post with no title")
    assert_includes post.errors[:title], "title is too short (minimum is 3 characters)"
  end

    test "when the user writes a title that is too over 300 characters is a message error" do
    new_user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = new_user.posts.create(title: "a" * 301, content: "this is a post with a title that is too big")
    assert_includes post.errors[:title], "title is too long (maximum is 300 characters)"
  end

  test "when the user writes a content that is less than 3 characters there is a message error" do
    new_user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = new_user.posts.create(title: "appropiate size title", content: "")
    assert_includes post.errors[:content], "content is too short (minimum is 3 characters)"
  end
  test "when the user writes a content that is over 10,000 characters there is a message error" do
    new_user = User.create(email: "cool_duck@mail.com", password: "123456")
    post = new_user.posts.create(title: "appropiate size title", content: "a" * 10001)
    assert_includes post.errors[:content], "content is too long (maximum is 10,000 characters)"
  end
end

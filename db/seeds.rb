Like.destroy_all
Comment.destroy_all
Gossip.destroy_all
User.destroy_all

user1 = User.create!(
  first_name: "Mira",
  last_name: "Doe",
  description: "Curieuse de nature",
  email: "mira@test.com",
  age: 22,
  password: "foobar"
)

user2 = User.create!(
  first_name: "Karl",
  last_name: "Smith",
  description: "Grand commère",
  email: "karl@test.com",
  age: 25,
  password: "foobar"
)

gossip1 = Gossip.create!(
  title: "Premier potin",
  content: "Rails est vraiment génial, je comprends enfin le MVC !",
  user: user1
)

gossip2 = Gossip.create!(
  title: "Sinatra adieu",
  content: "Sinatra était cool mais Rails, c'est une autre dimension.",
  user: user2
)

gossip3 = Gossip.create!(
  title: "Le secret",
  content: "Quelqu'un a mangé les croissants de la réunion du lundi.",
  user: user1
)

Comment.create!(content: "Excellent potin !", user: user1, gossip: gossip2)
Comment.create!(content: "Je confirme totalement.", user: user2, gossip: gossip1)

Like.create!(user: user1, gossip: gossip2)
Like.create!(user: user2, gossip: gossip1)
Like.create!(user: user2, gossip: gossip3)

puts "✅ Seeds chargés : #{User.count} users, #{Gossip.count} gossips, #{Comment.count} commentaires, #{Like.count} likes"

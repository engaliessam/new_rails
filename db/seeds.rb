# Seeds for Users and Editors

# Users
ali = User.find_or_create_by!(email: 'esam5071@gmail.com') do |u|
  u.name         = 'Ali Essam'
  u.dob          = '2000-09-1'
  u.phone_number = '+20102676313123'
  u.address      = 'Mansoura'
end

ahmed = User.find_or_create_by!(email: 'ahmed@example.com') do |u|
  u.name         = 'Ahmed Essam'
  u.dob          = '1985-07-22'
  u.phone_number = '01092291323123'
  u.address      = 'Mansoura'
end

# Posts
post1 = Post.find_or_create_by!(title: 'Introduction to Ruby on Rails') do |p|
  p.content = 'Rails is a full-stack web framework written in Ruby.'
  p.creator = ali
end

post2 = Post.find_or_create_by!(title: 'Understanding ActiveRecord Associations') do |p|
  p.content = 'ActiveRecord provides has_many, belongs_to, and has_many :through.'
  p.creator = ali
end

post3 = Post.find_or_create_by!(title: 'MVC Architecture Explained') do |p|
  p.content = 'Model-View-Controller separates data, presentation, and logic.'
  p.creator = ahmed
end

# Editors


editor1 = Editor.find_or_create_by!(email: 'eva@example.com') do |e|
  e.name = 'Ahmed Essam'
end

editor2 = Editor.find_or_create_by!(email: 'frank@example.com') do |e|
  e.name = 'Ali Essam'
end

# Many-to-Many: assign editors to posts via the join table
PostEditor.find_or_create_by!(post: post1, editor: editor1)
PostEditor.find_or_create_by!(post: post3, editor: editor1)
PostEditor.find_or_create_by!(post: post1, editor: editor2)
PostEditor.find_or_create_by!(post: post3, editor: editor2)
PostEditor.find_or_create_by!(post: post2, editor: editor2)


puts "Seeded #{User.count} users, #{Post.count} posts, #{Editor.count} editors, #{PostEditor.count} post-editor links."

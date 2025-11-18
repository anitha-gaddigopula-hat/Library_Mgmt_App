require_relative 'member'

class Teacher < Member
  def initialize(id, name)
    super(id, name, "Teacher")
  end

  def max_books_allowed
    5
  end
end
 
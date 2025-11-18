require_relative 'member'

class Student < Member
  def initialize(id, name)
    super(id, name, "Student")
  end

  def max_books_allowed
    3
  end
end

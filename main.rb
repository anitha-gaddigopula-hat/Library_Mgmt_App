require_relative 'book'
require_relative 'member'
require_relative 'student'
require_relative 'teacher'
require_relative 'issue'
require_relative 'library'

# INPUT VALIDATION METHODS

def get_valid_integer(prompt)
  loop do
    print prompt
    input = gets.chomp.strip

    if input.empty?
      puts "Input cannot be empty! Enter a number."
    elsif input.match?(/^\d+$/)
      return input.to_i
    else
      puts "Only numbers allowed!"
    end
  end
end


def get_valid_string(prompt)
  loop do
    print prompt
    input = gets.chomp.strip

    if input.empty?
      puts "Input cannot be empty! Please type something."
    elsif input.match?(/^[A-Za-z ]+$/)
      return input
    else
      puts "Only letters and spaces allowed!"
    end
  end
end

def get_valid_title(prompt)
  loop do
    print prompt
    input = gets.chomp.strip

    if input.empty?
      puts "Title cannot be empty! Please enter a valid title."
    else
      return input   # accept everything except empty
    end
  end
end



def get_valid_member_type(prompt)
  loop do
    print prompt
    input = gets.chomp.strip.capitalize

    if input.empty?
      puts "Type cannot be empty!"
    elsif %w[Student Teacher].include?(input)
      return input
    else
      puts "Enter only: Student or Teacher."
    end
  end
end


# MAIN MENU

library = Library.new

loop do
  puts "\n=== LIBRARY MANAGEMENT ==="
  puts "1. Add Book"
  puts "2. Add Member"
  puts "3. Issue Book"
  puts "4. Return Book"
  puts "5. List Books"
  puts "6. Exit"

  choice = get_valid_integer("Choose option: ")

  begin
    case choice

    # ========= ADD BOOK =========
    when 1
      title  = get_valid_title("Enter title: ")
      author = get_valid_string("Enter author: ")
      Book.create(title, author)

    # ========= ADD MEMBER =========
    when 2
      name = get_valid_string("Enter member name: ")
      type = get_valid_member_type("Enter type (Student/Teacher): ")

      Member.create(name, type)

    # ========= ISSUE BOOK =========
    when 3
      book_id   = get_valid_integer("Enter book ID: ")
      member_id = get_valid_integer("Enter member ID: ")

      Issue.issue_book(book_id, member_id)

    # ========= RETURN BOOK =========
    when 4
      book_id = get_valid_integer("Enter book ID to return: ")
      Issue.return_book(book_id)

    # ========= LIST BOOKS =========
    when 5
      library.list_books

    # ========= EXIT =========
    when 6
      puts "Exiting..."
      break

    else
      puts "Invalid option! Please choose a number (1-6)."
    end

  rescue => e
    puts "Error: #{e.message}"
  end
end

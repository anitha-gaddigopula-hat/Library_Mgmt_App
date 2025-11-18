require_relative 'database'
require_relative 'book'
require_relative 'member'

class Issue
  def self.issue_book(book_id, member_id)
    book = Book.find(book_id)
    member = Member.find(member_id)

    return puts "Book not found" unless book
    return puts "Member not found" unless member
    return puts "Book already issued" unless book.available

    if issued_count(member.id) >= member.max_books_allowed
      return puts "Member exceeded issuing limit"
    end

    db = Database.connect

    db.exec_params("INSERT INTO issues (book_id, member_id) VALUES ($1, $2)", [book_id, member_id])
    db.exec_params("UPDATE books SET available=false WHERE id=$1", [book_id])

    puts "Book '#{book.title}' issued to #{member.name}"
  rescue PG::Error => e   #Only database errors
      puts "Database Error while Issuing Book: #{e.message}"     
  rescue => e             #All StandardErrors(any ruby error)
    puts "Error while Issuing Book: #{e.message}"
  ensure
    db.close if db        # Always close DB
  end

  def self.issued_count(member_id)
    db = Database.connect
    result = db.exec_params("SELECT COUNT(*) FROM issues WHERE member_id=$1 AND return_date IS NULL", [member_id])
    result[0]['count'].to_i
  rescue PG::Error => e
    puts "Database Error in issued_count: #{e.message}"
    return 0
  ensure
    db.close if db
  end

  def self.return_book(book_id)
  db = Database.connect

  # 1. Check if book exists
  book_check = db.exec_params("SELECT * FROM books WHERE id = $1", [book_id])
  if book_check.ntuples.zero?
    puts "Book ID #{book_id} not found!"
    return
  end

  # 2. Check if book is currently issued (return_date is NULL)
  issue_check = db.exec_params("SELECT * FROM issues WHERE book_id = $1 AND return_date IS NULL", [book_id])
  if issue_check.ntuples.zero?
    puts "Book ID #{book_id} is not currently issued."
    return
  end

  # 3. If valid  update records
  db.exec_params("UPDATE issues SET return_date = CURRENT_DATE WHERE book_id = $1 AND return_date IS NULL", [book_id])
  db.exec_params("UPDATE books SET available = TRUE WHERE id = $1", [book_id])

  puts "Book returned successfully!"
  rescue PG::Error => e
  puts "Database Error While Returning Book: #{e.message}"

  rescue StandardError => e
  puts "Error While Returning Book: #{e.message}"

  ensure
  db.close if db
  end
end

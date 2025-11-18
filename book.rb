require_relative 'database'

class Book
  attr_reader :id, :title, :author
  attr_accessor :available

  def initialize(id, title, author, available)
    @id = id
    @title = title
    @author = author
    @available = available
  end

  def self.create(title, author)
    raise "Title cannot be empty" if title.strip.empty?
    raise "Author cannot be empty" if author.strip.empty?

    db = Database.connect
    db.exec_params("INSERT INTO books (title, author) VALUES ($1, $2)", [title, author])
    puts "Book added successfully!"
  rescue PG::Error => e   #Only database errors
      puts "Database Error while Adding Book: #{e.message}"     
  rescue => e             #All StandardErrors
    puts "Erro while Adding Book: #{e.message}"
  end

  def self.all
    db = Database.connect
    result = db.exec("SELECT * FROM books")
    result.map { |row| Book.new(row['id'], row['title'], row['author'], row['available'] == 't') }
  rescue PG::Error => e   #Only database errors
    puts "Database Error while Fetching Books: #{e.message}"     
  rescue => e             #All StandardErrors
    puts "Error while fetching Books: #{e.message}"
  end

  def self.find(id)
    db = Database.connect
    row = db.exec_params("SELECT * FROM books WHERE id=$1", [id]).first
    return nil unless row
    Book.new(row['id'], row['title'], row['author'], row['available'] == 't')
  rescue PG::Error => e   #Only database errors
    puts "Database Error while finding Book Id: #{e.message}"     
  rescue => e             #All StandardErrors
    puts "Error while finding Book Id: #{e.message}"
  end
end

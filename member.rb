require_relative 'database'

class Member
  attr_reader :id, :name, :type

  def initialize(id, name, type)
    @id = id
    @name = name
    @type = type
  end

  def self.create(name, type)
    raise "Name cannot be empty" if name.strip.empty?

    db = Database.connect
    db.exec_params("INSERT INTO members (name, type) VALUES ($1, $2)", [name, type])
    puts "Member added!"
  rescue PG::Error => e   #Only database errors
      puts "Database Error while Adding Member: #{e.message}"     
  rescue => e             #All StandardErrors
    puts "Error while Adding Member: #{e.message}"
  end

  def self.find(id)
    db = Database.connect
    row = db.exec_params("SELECT * FROM members WHERE id=$1", [id]).first
    return nil unless row

    if row['type'] == "Student"
      Student.new(row['id'], row['name'])
    else
      Teacher.new(row['id'], row['name'])
    end
  rescue PG::Error => e   #Only database errors
      puts "Database Error while finding Member: #{e.message}"     
  rescue => e             #All StandardErrors
    puts "Error while finding Member: #{e.message}"
  end

  def max_books_allowed
    2
  end
end

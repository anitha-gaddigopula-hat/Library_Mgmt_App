class Library
  def list_books
    books = Book.all
    books.each do |b|
      puts "#{b.id}. #{b.title} by #{b.author} (#{b.available ? 'Available' : 'Issued'})"
    end
  end
end

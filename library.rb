# library.rb
class Library
    attr_reader :books, :members
  
    def initialize
      @books = []
      @members = {}
    end
  
    # BOOK MANAGEMENT
    def add_book(book)
      @books << book
    end
  
    def available_books
      @books.select(&:available?)
    end
  
    # MEMBER MANAGEMENT
    def add_member(member)
      @members[member.member_id] = member
    end
  
    # TRANSACTIONS
    def borrow_book(member_id, book_id)
      member = @members[member_id]
      book = @books.find { |b| b.id == book_id }
  
      return "Invalid member or book" unless member && book
      return "Book not available" unless book.available?
  
      book.borrow
      member.add_book(book)
  
      "Book borrowed successfully"
    end
  
    def return_book(member_id, book_id)
      member = @members[member_id]
      book = member.borrowed_books.find { |b| b.id == book_id }
  
      return "Invalid return" unless book
  
      book.return_book
      member.return_book(book)
  
      "Book returned successfully"
    end
  end
  
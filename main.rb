# main.rb
require_relative 'book'
require_relative 'member'
require_relative 'library'

library = Library.new

# Books
b1 = PrintedBook.new("Ruby Basics", "Matz", 300)
b2 = EBook.new("Metaprogramming Ruby", "Paolo", "8MB")

library.add_book(b1)
library.add_book(b2)

# Members
m1 = Member.new(101, "Anu")
m2 = Member.new(102, "Rahul")

library.add_member(m1)
library.add_member(m2)

# Borrowing
puts library.borrow_book(101, 1)
puts library.borrow_book(102, 1) # Not available

# Available books
puts library.available_books.map(&:title)

# Returning
puts library.return_book(101, 1)
puts library.borrow_book(102, 1)

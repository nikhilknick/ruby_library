# book.rb
require_relative 'modules/borrowable'

class Book
  include Borrowable

  attr_accessor :title, :author
  attr_reader :id

  @@count = 0

  def initialize(title, author)
    @title = title
    @author = author
    @borrowed = false
    @@count += 1
    @id = @@count
  end
end


class PrintedBook < Book
  attr_reader :pages

  def initialize(title, author, pages)
    super(title, author)
    @pages = pages
  end
end

class EBook < Book
  attr_reader :file_size

  def initialize(title, author, file_size)
    super(title, author)
    @file_size = file_size
  end
end

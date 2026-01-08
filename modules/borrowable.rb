module Borrowable
    def borrow
      @borrowed = true
    end
  
    def return_book
      @borrowed = false
    end
  
    def available?
      !@borrowed
    end
  end
  
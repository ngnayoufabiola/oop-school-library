require_relative 'app'
def display_menu
  puts "\nPlease choose an option:"
  puts '1 - List all books'
  puts '2 - List all people'
  puts '3 - Create a person'
  puts '4 - Create a book'
  puts '5 - Create a rental'
  puts '6 - List rentals for a person'
  puts '7 - Exit'
end

def main
  app = App.new
  loop do
    display_menu
    choice = gets.chomp
    case choice
    when '1' then app.list_books
    when '2' then app.list_people
    when '3' then app.create_person
    when '4' then app.create_book
    when '5' then app.create_rental
    when '6' then app.list_rentals
    when '7'
      puts 'Goodbye!'
      break
    else
      puts 'Invalid option. Please try again.'
    end
  end
end

main

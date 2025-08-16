require "json"

file_path = "./tasks.json"
begin
  unless File.exist?(file_path)
    File.write(file_path, JSON.pretty_generate([]))
  end
rescue => e
  puts "An unexpected error occurred: #{e.class} - #{e.message}"
end

def load_tasks(file_path)
  JSON.parse(File.read(file_path))
end

def save_tasks(file_path, tasks)
  File.write(file_path, JSON.pretty_generate(tasks))
end

def list_tasks(tasks)
  puts "Your To-Do List:"
  if !tasks || tasks.empty?
    "There is no tasks yet!"
  end
  tasks.each_with_index do |task, index|
    puts "#{(index + 1)}. #{task["done"] == true ? "[x]" : "[ ]"} #{task['title']}"
  end
end

loop do
  puts
  puts "--- To-Do CLI ---"
  puts "1. List tasks"
  puts "2. Add tasks"
  puts "3. Mark task as done"
  puts "4. Delete task"
  puts "5. Exit"
  print "Choose an option: "
  user_input = gets.chomp
  puts

  tasks = load_tasks(file_path)

  case user_input
  when "1"
    list_tasks(tasks)

  when "2"
    puts "Enter the task title: "
    title = gets.chomp
    tasks << { "title" => title, "done" => false}
    save_tasks(file_path, tasks)
    puts "Task added!"

  when "3"
    list_tasks(tasks)
    print "Enter the task number to mark as done: "
    index = gets.chomp.to_i - 1
    tasks[index]["done"] = !tasks[index]["done"]
    save_tasks(file_path, tasks)
    puts "Task marked as done!"

  when "4"
    list_tasks(tasks)
    puts "Enter the task number to delete: "
    index = gets.chomp.to_i - 1
    tasks.delete_at(index)
    save_tasks(file_path, tasks)
    puts "Task deleted!"

  when "5"
    break

  else
    puts "Invalid choice, try again."
  end
end

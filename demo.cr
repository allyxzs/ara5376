# Command-line demo for ARA 5376 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5376"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5376.summary(lang)
puts Ara5376.privacy_note(lang)
puts
puts "== Ideas =="
Ara5376::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5376.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5376.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5376.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5376::Task.new("venue", true), Ara5376::Task.new("cake")]
guests = [Ara5376::Guest.new("Ana", 1, true), Ara5376::Guest.new("Bob", 1)]
moments = [Ara5376::Moment.new("19:00", "arrival"), Ara5376::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5376.tasks_done(tasks)}/#{tasks.size} (#{Ara5376.progress(Ara5376.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5376.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5376.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5376.budget_share(195.5, guests.size)}"
puts Ara5376.retrospective(moments, lang)
puts Ara5376.welcome("Allyson", lang)

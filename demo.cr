# Command-line demo for ARA 5433 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5433"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5433.summary(lang)
puts Ara5433.privacy_note(lang)
puts
puts "== Ideas =="
Ara5433::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5433.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5433.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5433.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5433::Task.new("venue", true), Ara5433::Task.new("cake")]
guests = [Ara5433::Guest.new("Ana", 1, true), Ara5433::Guest.new("Bob", 1)]
moments = [Ara5433::Moment.new("19:00", "arrival"), Ara5433::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5433.tasks_done(tasks)}/#{tasks.size} (#{Ara5433.progress(Ara5433.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5433.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5433.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5433.budget_share(195.5, guests.size)}"
puts Ara5433.retrospective(moments, lang)
puts Ara5433.welcome("Allyson", lang)

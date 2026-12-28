# Command-line demo for ARA 5612 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5612"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5612.summary(lang)
puts Ara5612.privacy_note(lang)
puts
puts "== Ideas =="
Ara5612::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5612.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5612.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5612.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5612::Task.new("venue", true), Ara5612::Task.new("cake")]
guests = [Ara5612::Guest.new("Ana", 1, true), Ara5612::Guest.new("Bob", 1)]
moments = [Ara5612::Moment.new("19:00", "arrival"), Ara5612::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5612.tasks_done(tasks)}/#{tasks.size} (#{Ara5612.progress(Ara5612.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5612.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5612.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5612.budget_share(195.5, guests.size)}"
puts Ara5612.retrospective(moments, lang)
puts Ara5612.welcome("Allyson", lang)

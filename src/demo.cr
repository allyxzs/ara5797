# Command-line demo for ARA 5797 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5797"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5797.summary(lang)
puts Ara5797.privacy_note(lang)
puts
puts "== Ideas =="
Ara5797::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5797.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5797.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5797.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5797::Task.new("venue", true), Ara5797::Task.new("cake")]
guests = [Ara5797::Guest.new("Ana", 1, true), Ara5797::Guest.new("Bob", 1)]
moments = [Ara5797::Moment.new("19:00", "arrival"), Ara5797::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5797.tasks_done(tasks)}/#{tasks.size} (#{Ara5797.progress(Ara5797.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5797.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5797.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5797.budget_share(195.5, guests.size)}"
puts Ara5797.retrospective(moments, lang)
puts Ara5797.welcome("Allyson", lang)

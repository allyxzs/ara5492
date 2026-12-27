# Command-line demo for ARA 5492 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5492"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5492.summary(lang)
puts Ara5492.privacy_note(lang)
puts
puts "== Ideas =="
Ara5492::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5492.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5492.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5492.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5492::Task.new("venue", true), Ara5492::Task.new("cake")]
guests = [Ara5492::Guest.new("Ana", 1, true), Ara5492::Guest.new("Bob", 1)]
moments = [Ara5492::Moment.new("19:00", "arrival"), Ara5492::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5492.tasks_done(tasks)}/#{tasks.size} (#{Ara5492.progress(Ara5492.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5492.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5492.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5492.budget_share(195.5, guests.size)}"
puts Ara5492.retrospective(moments, lang)
puts Ara5492.welcome("Allyson", lang)

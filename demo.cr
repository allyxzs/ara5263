# Command-line demo for ARA 5263 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5263"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5263.summary(lang)
puts Ara5263.privacy_note(lang)
puts
puts "== Ideas =="
Ara5263::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5263.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5263.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5263.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5263::Task.new("venue", true), Ara5263::Task.new("cake")]
guests = [Ara5263::Guest.new("Ana", 1, true), Ara5263::Guest.new("Bob", 1)]
moments = [Ara5263::Moment.new("19:00", "arrival"), Ara5263::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5263.tasks_done(tasks)}/#{tasks.size} (#{Ara5263.progress(Ara5263.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5263.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5263.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5263.budget_share(195.5, guests.size)}"
puts Ara5263.retrospective(moments, lang)
puts Ara5263.welcome("Allyson", lang)

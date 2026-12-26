# Command-line demo for ARA 4497 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4497"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4497.summary(lang)
puts Ara4497.privacy_note(lang)
puts
puts "== Ideas =="
Ara4497::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4497.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4497.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4497.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4497::Task.new("venue", true), Ara4497::Task.new("cake")]
guests = [Ara4497::Guest.new("Ana", 1, true), Ara4497::Guest.new("Bob", 1)]
moments = [Ara4497::Moment.new("19:00", "arrival"), Ara4497::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4497.tasks_done(tasks)}/#{tasks.size} (#{Ara4497.progress(Ara4497.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4497.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4497.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4497.budget_share(195.5, guests.size)}"
puts Ara4497.retrospective(moments, lang)
puts Ara4497.welcome("Allyson", lang)

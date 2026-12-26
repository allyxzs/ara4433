# Command-line demo for ARA 4433 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4433"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4433.summary(lang)
puts Ara4433.privacy_note(lang)
puts
puts "== Ideas =="
Ara4433::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4433.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4433.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4433.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4433::Task.new("venue", true), Ara4433::Task.new("cake")]
guests = [Ara4433::Guest.new("Ana", 1, true), Ara4433::Guest.new("Bob", 1)]
moments = [Ara4433::Moment.new("19:00", "arrival"), Ara4433::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4433.tasks_done(tasks)}/#{tasks.size} (#{Ara4433.progress(Ara4433.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4433.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4433.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4433.budget_share(195.5, guests.size)}"
puts Ara4433.retrospective(moments, lang)
puts Ara4433.welcome("Allyson", lang)

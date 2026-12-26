# Command-line demo for ARA 4336 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4336"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4336.summary(lang)
puts Ara4336.privacy_note(lang)
puts
puts "== Ideas =="
Ara4336::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4336.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4336.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4336.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4336::Task.new("venue", true), Ara4336::Task.new("cake")]
guests = [Ara4336::Guest.new("Ana", 1, true), Ara4336::Guest.new("Bob", 1)]
moments = [Ara4336::Moment.new("19:00", "arrival"), Ara4336::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4336.tasks_done(tasks)}/#{tasks.size} (#{Ara4336.progress(Ara4336.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4336.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4336.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4336.budget_share(195.5, guests.size)}"
puts Ara4336.retrospective(moments, lang)
puts Ara4336.welcome("Allyson", lang)

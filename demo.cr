# Command-line demo for ARA 4105 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4105"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4105.summary(lang)
puts Ara4105.privacy_note(lang)
puts
puts "== Ideas =="
Ara4105::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4105.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4105.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4105.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4105::Task.new("venue", true), Ara4105::Task.new("cake")]
guests = [Ara4105::Guest.new("Ana", 1, true), Ara4105::Guest.new("Bob", 1)]
moments = [Ara4105::Moment.new("19:00", "arrival"), Ara4105::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4105.tasks_done(tasks)}/#{tasks.size} (#{Ara4105.progress(Ara4105.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4105.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4105.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4105.budget_share(195.5, guests.size)}"
puts Ara4105.retrospective(moments, lang)
puts Ara4105.welcome("Allyson", lang)

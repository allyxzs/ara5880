# Command-line demo for ARA 5880 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5880"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5880.summary(lang)
puts Ara5880::FUNC[lang]
puts Ara5880.privacy_note(lang)
puts
puts "== Ideas =="
Ara5880::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5880.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5880.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5880.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5880.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5880.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5880.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5880.bortle_label(4, lang)}"
tasks = [Ara5880::Task.new("targets", true), Ara5880::Task.new("gear")]
records = [Ara5880::Record.new("Orion", 1, true), Ara5880::Record.new("Crux", 1)]
moments = [Ara5880::Moment.new("21:00", "start"), Ara5880::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5880.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5880.checked_count(records)}/#{records.size}"
puts Ara5880.retrospective(moments, lang)

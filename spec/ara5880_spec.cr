require "spec"
require "../src/ara5880"

describe Ara5880 do
  it "identifies itself in three languages" do
    Ara5880.summary("en").should contain("ARA 5880")
    Ara5880.summary("pt").should contain("ARA 5880")
    Ara5880.summary("es").should contain("ARA 5880")
    Ara5880::FUNC["en"].empty?.should be_false
    Ara5880::FUNC["pt"].empty?.should be_false
    Ara5880::FUNC["es"].empty?.should be_false
  end

  it "has ideas in EN, PT and ES" do
    Ara5880::IDEAS.size.should eq(4)
    Ara5880::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and records" do
    Ara5880.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5880::Task.new("a", true), Ara5880::Task.new("b")]
    Ara5880.tasks_done(tasks).should eq(1)
    records = [Ara5880::Record.new("Orion", 1, true), Ara5880::Record.new("Crux", 2)]
    Ara5880.checked_count(records).should eq(1)
    Ara5880.records_in_group(records, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 28)
    Ara5880.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5880::Moment.new("23:00", "milky way"), Ara5880::Moment.new("21:00", "start")]
    Ara5880.sorted_moments(moments).first.note.should eq("start")
  end

  it "does night-sky math" do
    Ara5880.moon_illumination(0.0).should eq(0.0)
    Ara5880.moon_illumination(14.765).should be_close(100.0, 0.2)
    Ara5880.magnification(1200.0, 25.0).should eq(48.0)
    Ara5880.exit_pupil(200.0, 50.0).should eq(4.0)
    Ara5880.exposure_seconds(25.0).should eq(20.0)
    Ara5880.shadow_length(1.0, 45.0).should eq(1.0)
    Ara5880.expected_meteors(2.0, 60.0, 0.5).should eq(60.0)
    Ara5880.bortle_label(1, "en").empty?.should be_false
    Ara5880.bortle_label(9, "pt").empty?.should be_false
  end

  it "states safety and privacy in three languages" do
    Ara5880.safety_note("en").should contain("certified")
    Ara5880.safety_note("pt").should contain("certificado")
    Ara5880.safety_note("es").should contain("certificado")
    Ara5880.privacy_note("en").should contain("device")
    Ara5880.privacy_note("pt").should contain("aparelho")
    Ara5880.privacy_note("es").should contain("dispositivo")
    Ara5880.search_ideas("", "en").size.should eq(4)
  end
end

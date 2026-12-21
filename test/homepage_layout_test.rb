# frozen_string_literal: true

require "date"
require "minitest/autorun"
require "yaml"

class HomepageLayoutTest < Minitest::Test
  ROOT = File.expand_path("..", __dir__)
  LAYOUT = File.read(File.join(ROOT, "_layouts/default.html"))
  BADGES = File.read(File.join(ROOT, "_includes/store-badges.html"))
  HOME_SCRIPT = File.read(File.join(ROOT, "assets/js/home.js"))
  CHAPTERS = YAML.safe_load_file(File.join(ROOT, "_data/home_chapters.yml"))
  STYLES = File.read(File.join(ROOT, "main.scss"))
  ANIMATIONS = File.read(File.join(ROOT, "assets/js/animations.js"))
  PRESS_STRIP = File.read(File.join(ROOT, "_includes/press-marquee.html"))
  PRESS = YAML.safe_load_file(File.join(ROOT, "_data/press.yml"), permitted_classes: [Date])
  FAQ = YAML.safe_load_file(File.join(ROOT, "_data/home_faq.yml"))

  def test_homepage_leads_with_the_product_chapters_hero
    assert_includes LAYOUT, 'class="home-hero"'
    assert_includes LAYOUT, "Your collection.<br>Precisely."
    assert_includes LAYOUT, "Free to download. One-time unlock available."
    assert_includes LAYOUT, "store-badges.html"
    assert_includes LAYOUT, "assets/js/home.js"
    refute_includes LAYOUT, "beta-organizer.html"
    refute_includes LAYOUT, "record-organizer.js"
    refute_includes LAYOUT, 'class="hero-stats"'
  end

  def test_homepage_links_to_the_google_play_release
    assert_includes BADGES, "site.playstore_link"
    assert_includes BADGES, 'aria-label="Download My Vinyl+ for Android on Google Play"'
    assert_includes LAYOUT, 'id="android-beta"'
    assert_includes LAYOUT, "'/changelog/android/' | relative_url"
    refute_includes LAYOUT, "Android waitlist"
    refute_includes LAYOUT, "formsubmit.co"
  end

  def test_feature_chapters_pin_a_screen_that_follows_the_text
    assert_equal 4, CHAPTERS.length
    assert_includes LAYOUT, "data-chapter-shot"
    assert_includes LAYOUT, "home-chapter__inline"
    assert_includes HOME_SCRIPT, "requestAnimationFrame"
    assert_match(/\.home-chapters__media \{.*?position: sticky;/m, STYLES)
    CHAPTERS.each { |chapter| assert File.exist?(File.join(ROOT, chapter.fetch("image"))), chapter.fetch("image") }
  end

  def test_press_reviews_are_keyboard_tabs
    assert_includes LAYOUT, 'role="tablist"'
    assert_includes LAYOUT, 'role="tabpanel"'
    assert_includes HOME_SCRIPT, "ArrowRight"
    assert_includes HOME_SCRIPT, "aria-selected"
  end

  def test_homepage_copy_uses_the_current_brand_without_unverified_metrics
    titles = CHAPTERS.map { |chapter| chapter.fetch("title") }
    assert_includes titles, "Never buy the same record twice."
    assert_includes LAYOUT, "What's new in My Vinyl+"
    assert CHAPTERS.any? { |chapter| chapter.fetch("body").include?("millions of Discogs releases") }
    refute_includes LAYOUT, "My Vinyls"
    refute_includes LAYOUT, "aggregateRating"
    refute_includes LAYOUT, "15M+"
  end

  def test_content_is_visible_without_intersection_observer_callbacks
    refute_includes ANIMATIONS, 'style.opacity = "0"'
    refute_includes ANIMATIONS, "IntersectionObserver"
  end

  def test_seen_in_strip_follows_the_hero_and_links_every_logo
    assert_operator LAYOUT.index("press-marquee.html"), :>, LAYOUT.index('class="home-hero"')
    assert_includes PRESS_STRIP, "Seen in"
    assert_includes PRESS_STRIP, 'href="{{ outlet.url }}" target="_blank" rel="noopener"'
    assert_includes PRESS_STRIP, 'aria-hidden="true"'
    assert_includes STYLES, "@keyframes press-marquee"
    assert_match(/prefers-reduced-motion: reduce.*?\.press-strip__track.*?animation: none;/m, STYLES)
  end

  def test_press_outlets_have_logos_and_direct_links
    names = PRESS.map { |outlet| outlet.fetch("name") }
    assert_includes names, "iPhoneItalia"
    assert_includes names, "Hifimanie.cz"
    PRESS.each do |outlet|
      assert_match(%r{\Ahttps://}, outlet.fetch("url"))
      refute_includes outlet.fetch("url"), "lnkd.in"
      assert File.exist?(File.join(ROOT, "_includes/press-logos", outlet.fetch("logo"))), outlet.fetch("logo")
    end
  end

  def test_homepage_faq_includes_the_discogs_comparison
    questions = FAQ.map { |item| item.fetch("question") }
    assert_includes questions, "Why not just use Discogs?"
    assert_includes LAYOUT, "site.data.home_faq"
  end
end

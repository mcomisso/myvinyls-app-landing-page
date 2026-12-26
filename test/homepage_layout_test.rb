# frozen_string_literal: true

require "date"
require "minitest/autorun"
require "yaml"

class HomepageLayoutTest < Minitest::Test
  ROOT = File.expand_path("..", __dir__)
  LAYOUT = File.read(File.join(ROOT, "_layouts/default.html"))
  ORGANIZER = File.read(File.join(ROOT, "_includes/beta-organizer.html"))
  FEATURES = File.read(File.join(ROOT, "_includes/features.html"))
  VIDEO_CAPTIONS = File.read(File.join(ROOT, "assets/media/hero-swift.vtt"))
  STYLES = File.read(File.join(ROOT, "main.scss"))
  ANIMATIONS = File.read(File.join(ROOT, "assets/js/animations.js"))
  PRESS_STRIP = File.read(File.join(ROOT, "_includes/press-marquee.html"))
  PRESS = YAML.safe_load_file(File.join(ROOT, "_data/press.yml"), permitted_classes: [Date])
  FAQ = YAML.safe_load_file(File.join(ROOT, "_data/home_faq.yml"))

  def test_homepage_promotes_the_interactive_collection_hero
    assert_includes LAYOUT, "beta-organizer.html"
    assert_includes LAYOUT, 'prototype_label="Built for record collectors"'
    assert_includes LAYOUT, 'heading="Your vinyl records, wherever you are."'
    assert_includes LAYOUT, 'supporting_copy="Free to download. One-time unlock available."'
    assert_includes LAYOUT, 'instruction="Hover over a record to scan it into the app."'
    assert_includes LAYOUT, "assets/js/record-organizer.js"
    refute_includes LAYOUT, 'class="hero-stats"'
  end

  def test_homepage_links_to_the_google_play_release
    assert_includes ORGANIZER, 'class="playstore-badge"'
    refute_includes ORGANIZER, 'class="beta-stamp"'
    assert_includes LAYOUT, 'id="android-beta"'
    assert_includes LAYOUT, "Download My Vinyl+ from the App Store or Google Play"
    assert_includes LAYOUT, "'/changelog/android/' | relative_url"
    assert_includes LAYOUT, 'class="playstore-badge large"'
    refute_includes LAYOUT, "Android waitlist"
    refute_includes LAYOUT, "formsubmit.co"
  end

  def test_mobile_hero_retains_the_product_video
    assert_includes ORGANIZER, "mobile_video"
    assert_includes ORGANIZER, "autoplay muted loop playsinline"
    assert_includes ORGANIZER, "assets/media/hero-poster.webp"
    assert_includes ORGANIZER, "assets/media/hero-swift.mp4"
    assert_includes ORGANIZER, "assets/media/hero-swift.vtt"
    assert_match(/\.collection-hero--with-mobile-video.*?\.record-organizer,.*?display: none;.*?\.collection-hero__mobile-video.*?display: flex;/m, STYLES)
  end

  def test_homepage_uses_the_phone_cursor_component_option
    assert_includes LAYOUT, "cursor_scanner=true"
    assert_includes ORGANIZER, "data-cursor-scanner="
    assert_includes STYLES, '.record-organizer[data-cursor-scanner="true"]'
  end

  def test_homepage_copy_uses_the_current_brand_without_unverified_metrics
    assert_includes LAYOUT, "Avoid buying the same record twice"
    assert_includes LAYOUT, "What's new in My Vinyl+"
    assert_includes FEATURES, "Explore millions of releases from Discogs."
    assert_includes VIDEO_CAPTIONS, "My Vinyl+ app preview."
    refute_includes LAYOUT, "My Vinyls"
    refute_includes LAYOUT, "aggregateRating"
    refute_includes FEATURES, "15M+"
  end

  def test_content_is_visible_without_intersection_observer_callbacks
    refute_includes ANIMATIONS, 'style.opacity = "0"'
    refute_includes ANIMATIONS, "IntersectionObserver"
  end

  def test_seen_in_strip_follows_the_hero_and_links_every_logo
    assert_operator LAYOUT.index("press-marquee.html"), :>, LAYOUT.index("beta-organizer.html")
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

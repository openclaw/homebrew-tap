# frozen_string_literal: true

require "digest"
require "rubygems/package"
require "zlib"

archive, installed = ARGV
expected = {}
Zlib::GzipReader.open(archive) do |gzip|
  Gem::Package::TarReader.new(gzip) do |entries|
    entries.each do |entry|
      next unless entry.file?

      # The tagged source wraps skills/ in one directory. The native archive
      # places skills/ beside the executable. Compare the complete installed tree.
      match = %r{\A(?:[^/]+/)?skills/autoreview/(.+)\z}.match(entry.full_name.delete_prefix("./"))
      next unless match

      name = match[1]
      abort "duplicate archived skill file: #{name}" if expected.key?(name)
      expected[name] = Digest::SHA256.hexdigest(entry.read)
    end
  end
end

actual = {}
Dir.glob("**/*", File::FNM_DOTMATCH, base: installed).each do |name|
  path = File.join(installed, name)
  actual[name] = Digest::SHA256.file(path).hexdigest if File.file?(path)
end
abort "installed skill differs from published archive" if expected.empty? || actual != expected
puts "PASS verified #{actual.size} installed skill files against archive SHA256 #{Digest::SHA256.file(archive).hexdigest}"

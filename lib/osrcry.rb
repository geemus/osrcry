dir = File.dirname(__FILE__)
require File.join(dir, 'osrcry', 'code_of_conduct')
require File.join(dir, 'osrcry', 'contributing')
require File.join(dir, 'osrcry', 'contributors')
require File.join(dir, 'osrcry', 'license')
require File.join(dir, 'osrcry', 'security')
require File.join(dir, 'osrcry', 'stale')
require File.join(dir, 'osrcry', 'version')

module Osrcry

  def self.email
    @email ||= begin
      email = ENV['OSRCRY_EMAIL'].to_s.strip
      email = `git config user.email`.strip if email.empty?
      email unless email.empty?
    end
  end

  def self.remote
    @remote ||= `git remote -v`.split("\n").detect {|line| line =~ /^origin/}
  end

  def self.repo
    @repo ||= remote_captures.last
  end

  def self.user
    @user ||= remote_captures.first
  end

  def self.remote_captures
    remote.match(%r{github\.com[:/]([\w.-]+)/([\w.-]+?)(?:\.git)?\s}).captures
  end

end

module Osrcry
  class Security
    def self.execute
      unless Osrcry.email
        puts "Unable to create SECURITY.md due to missing email.\nPlease set ENV['OSRCRY_EMAIL'] or add git config user.email and try again."
        return
      end

      security = <<-SECURITY
# Security Policy

## Supported Versions

Security fixes are released for the latest version only. Please upgrade before
reporting, if you can.

## Reporting a Vulnerability

**Please do not report security vulnerabilities through public issues, pull
requests, or discussions.**

Report privately via GitHub's private vulnerability reporting:
https://github.com/#{Osrcry.user}/#{Osrcry.repo}/security/advisories/new

Helpful details to include:

* Affected version(s)
* Steps to reproduce, or a proof of concept
* Impact: what an attacker could do

If you can't use GitHub, or haven't heard back within 7 days, email
#{Osrcry.email.strip}.

## What to Expect

This project is maintained by volunteers, so responses are best effort. We aim
to acknowledge reports within a few days, keep you updated in the advisory, and
request a CVE through GitHub where appropriate. Reporters are credited in the
published advisory unless they'd prefer not to be.

## Disclosure

We follow coordinated disclosure. Please allow up to 90 days, or until a fix is
released (whichever comes first), before disclosing publicly.

## Scope

Vulnerabilities in dependencies should be reported to those projects directly.
This project does not offer a bug bounty.
SECURITY

      File.open('SECURITY.md', 'w') do |file|
        file.write(security)
      end
    end
  end
end
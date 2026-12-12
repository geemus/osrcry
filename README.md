# osrcry

Open Sourcery - Tools for open source project management.

## Installation

Add this line to your application's Gemfile:

    gem 'osrcry'

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install osrcry

## Usage

To generate an updated LICENSE.md (will update year-range of copyright if needed):

    $ osrcry license

To generate a default CONTRIBUTING.md:

    $ osrcry contributing

To generate an up to date CONTRIBUTORS.md:

    $ osrcry contributors

To generate a default SECURITY.md (requires `OSRCRY_EMAIL` or git config user.email):

    $ osrcry security

To lookup stale issues (years, months, weeks or days old):

    $ osrcry stale years
    $ osrcry stale months
    $ osrcry stale weeks
    $ osrcry stale days

Additionally, you may list multiple commands to do them all in one command.

## Getting Help

<!-- * [General Documentation](http://geemus.github.io/osrcry). -->
* Ask specific questions on [Stack Overflow](http://stackoverflow.com/questions/tagged/osrcry).
* Report bugs and discuss potential features in [Github issues](https://github.com/geemus/osrcry/issues).

## Contributing

Please refer to [CONTRIBUTING.md](https://github.com/geemus/osrcry/blob/master/CONTRIBUTING.md).

## License

Please refer to [LICENSE.md](https://github.com/geemus/osrcry/blob/master/LICENSE.md).

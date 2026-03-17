## Rails Issue Tracker

Simple issue tracking.

### Requirements

- **Ruby**: see `.ruby-version`
- **Bundler**: `gem install bundler`
- **Database**: SQLite (default Rails config in `config/database.yml`)

### Setup

```bash
bundle install
bin/rails db:setup
```

### Running

```bash
bin/rails server
```

### Tests

```bash
bin/rails test
```
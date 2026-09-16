# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.1.0] - Unreleased

### Added
- LICENSE file
- `.env.example` for easier setup
- `CONTRIBUTING.md`
- Docker support
- Proper CI workflow

### Fixed
- Critical callback bug in `fetchData.js`
- Retry logic singleton bug in `downloadHere.js`
- `/multi` endpoint crash when `url` param missing
- `/u` endpoint overwriting `url.txt` on each iteration
- Backup API retry using wrong API host
- `/ping` endpoint always returning Busy
- `/multi` endpoint sending headers twice

### Changed
- Updated dependencies

### Security
- Added input validation
- Improved error handling

---

## [1.0.0] - 2024-04-16

### Added
- Initial release
- Single and bulk download support
- ZIP archiving and FTP transfer
- Dual API failover

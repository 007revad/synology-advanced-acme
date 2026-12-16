# Roadmap

> English original. German version: [ROADMAP.de.md](ROADMAP.de.md)

Advanced ACME is in beta. This page describes the way to the first final version and how versions are numbered.

## 0.2.0 – first final version

**Target: mid-February 2027**, once the criteria below are met.

### Criteria

- [ ] **Feature freeze:** until 0.2.0, regular versions bring fixes only, and updates of the bundled acme.sh.
- [ ] **First automatic renewals confirmed** with several DNS providers and on DSM 6.2.4. Certificates are renewed 30 days before they expire, so most installations renew for the first time in late January or early February 2027. Please report yours (DNS provider, DSM version) in the [forum thread](https://www.synology-forum.de/threads/advanced-acme-automatische-ssl-zertifikate-ionos-lets-encrypt-zerossl.142185/) or as a [GitHub issue](https://github.com/SoulInfernoDE/synology-advanced-acme/issues). Confirmed so far: Cloudflare, Hetzner.
- [ ] **About two weeks without new bug reports** after that.

### Content

- [ ] **Certificates from another NAS**, so far in the test builds 0.1.9x (branch `peer-import`), with texts in all 20 languages.
- [ ] **No beta flag** in the package.
- [ ] A version number above all test builds so far.

### Release

First as a GitHub pre-release. After about a week without bug reports it becomes the latest release, the version that package sources offer.

## Version numbers

| Kind | Until 0.2.0 | From 0.2.0 |
| --- | --- | --- |
| Regular versions | 0.1.x (currently 0.1.21) | 0.2.0 and higher |
| Test builds of new features | 0.1.9x | 0.1.9xx (up to 0.1.999) |

Until 0.2.0, test builds are numbered above the regular versions, so package sources that offer every newer version also offer the test builds ([issue #1](https://github.com/SoulInfernoDE/synology-advanced-acme/issues/1)). From 0.2.0 on, test builds stay below the regular versions and are no longer offered as updates. To try a test build on 0.2.x, uninstall Advanced ACME **without** "Delete data" and install the test build; go back the same way. Settings and certificates are kept.

## After 0.2.0

- New features come in test builds first, then in the next regular version.
- Updates of the bundled acme.sh come as regular versions after they were tested.

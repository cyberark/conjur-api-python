# Changelog
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](http://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.2.1] - 2026-10-20

### Security
- Upgraded certifi to 2026.10.19.

## [0.2.0] - 2026-08-05

### Added
- `AWSIAMAuthenticationStrategy` for authenticating via `authn-iam`, signing an
  AWS STS `GetCallerIdentity` request with SigV4. (CNJR-14083)
- `AzureAuthenticationStrategy` for authenticating via `authn-azure` using a
  Managed Identity token from the Azure Instance Metadata Service, supporting
  both system-assigned and user-assigned identities. (CNJR-14083)
- `GCPAuthenticationStrategy` for authenticating via `authn-jwt/gcp` using a GCP
  instance metadata identity token, with an optional pre-obtained JWT to bypass
  the metadata service. (CNJR-14083)
- `CertAuthenticationStrategy` for certificate-based (mTLS) authentication via
  `authn-cert`, supporting both request mode (explicit `host_id`) and SPIFFE mode
  (host derived from the certificate's SPIFFE SAN URI). Adds client-certificate
  support to the SSL context factory. (CNJR-14082)

### Fixed
- Set `CONJUR_AUTHN_ALLOWED_IP_RANGES` in the integration test environment so
  Conjur's new SSRF guard does not block the authn-oidc `provider-uri` fetch to
  the compose-local mock OIDC server. (CNJR-13786)

## [0.1.11] - 2026-07-02

### Changed
- Replace disabled OIDC v1 (`id_token`) authentication flow with OIDC v2
  (authorization code + PKCE). (CNJR-14274)

### Security
- Relax `cryptography` constraint to `>=48.0.1` (CVE-2026-34180 /
  SNYK-PYTHON-CRYPTOGRAPHY-17344551), unblocking downstream consumers capped
  by the previous `~=46.0.5` pin. No upper bound — `cryptography` is a
  transitive dependency and is not imported directly.

## [0.1.10] - 2026-03-24

### Security
- Update python dependencies

### Fixed
- Fixed missing 'packaging' dependency [cyberark/conjur-api-python#56](https://github.com/cyberark/conjur-api-python/issues/56)

## [0.1.9] - 2025-12-31

### Added
- Support dry_run parameter for policy load methods, based on [PR #51](https://github.com/cyberark/conjur-api-python/pull/51). (CNJR-11338)

## [0.1.8] - 2025-11-07

### Changed
- Remove `async_timeout` dependency
- Clarify authentication methods in README.md

## [0.1.7] - 2025-10-16

### Added
- Added `close-stale.yml` GitHub workflow

## [0.1.6] - 2025-09-08

### Changed
- Updated README.md, CONTRIBUTING.md, and SECURITY.md to align with Conjur Enterprise name change to Secrets Manager. (CNJR-10970)

### Security
- Update python dependencies

## [0.1.5] - 2025-05-01

### Added
- Add support for configuring an external logger
  [cyberark/conjur-api-python#54](https://github.com/cyberark/conjur-api-python/issues/54), CNJR-9408

## [0.1.4] - 2025-03-26

### Fixed
- Fixed logging errors
  [cyberark/conjur-api-python#53](https://github.com/cyberark/conjur-api-python/issues/53), CNJR-9054

## [0.1.3] - 2025-02-24

### Added
- Add support for authn-jwt
  [cyberark/conjur-api-python#50](https://github.com/cyberark/conjur-api-python/pull/50)

## [0.1.2] - 2024-08-01

### Security
- Update python dependencies

## [0.1.1] - 2024-03-14

### Added
- Add proxy parameter for http requests to Conjur (ONYX-48020)

### Security
- Upgrade ubuntu base image in Dockerfile.test to 23.04
  [conjur-api-python#41](https://github.com/cyberark/conjur-api-python/pull/41)
- Upgrade aiohttp and cryptography (CONJSE-1841, CONJSE-1844)

## [0.1.0] - 2023-02-14

### Added
- Add support for Role Memberships endpoint
  [conjur-api-python#30](https://github.com/cyberark/conjur-api-python/pull/33)
- Add support for Check Privilege endpoint
  [conjur-api-python#34](https://github.com/cyberark/conjur-api-python/pull/34)
- Add support for Show Role endpoint
  [conjur-api-python#30](https://github.com/cyberark/conjur-api-python/pull/30)
- Add `role_exists` method
  [conjur-api-python#35](https://github.com/cyberark/conjur-api-python/pull/35)
- Add support for Show Resource endpoint
  [conjur-api-python#31](https://github.com/cyberark/conjur-api-python/pull/31)
- Add `resource_exists` method
  [conjur-api-python#32](https://github.com/cyberark/conjur-api-python/pull/32)
- Add support for LDAP authentication
  [conjur-api-python#22](https://github.com/cyberark/conjur-api-python/pull/22)
- Supplying api token manually is now supported
  [conjur-api-python#19](https://github.com/cyberark/conjur-api-python/pull/19)
- Add support for OIDC authentication
  [conjur-api-python#19](https://github.com/cyberark/conjur-api-python/pull/19)
- Add support for enabling and disabling of an authenticator
  [conjur-api-python#19](https://github.com/cyberark/conjur-api-python/pull/19)
- Add support for creating hosts using host factory with provided annotations
  [conjur-api-python#19](https://github.com/cyberark/conjur-api-python/pull/19)
- The `get_server_info` method is now available in SDK. It is only supported against Conjur enterprise server
  [conjur-api-python#19](https://github.com/cyberark/conjur-api-python/pull/19)

### Changed
- Include system truststore certs even if cert_file config is present
  [conjur-api-python#37](https://github.com/cyberark/conjur-api-python/pull/37)
- Abstract authentication flow into new `AuthenticationStrategyInterface`
  [conjur-api-python#20](https://github.com/cyberark/conjur-api-python/pull/20)
- Store API key in `CreditentialsData` object
  [conjur-api-python#23](https://github.com/cyberark/conjur-api-python/pull/23)

[Unreleased]: https://github.com/cyberark/conjur-api-python/compare/v0.2.1...HEAD
[0.2.1]: https://github.com/cyberark/conjur-api-python/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/cyberark/conjur-api-python/compare/v0.1.11...v0.2.0
[0.1.11]: https://github.com/cyberark/conjur-api-python/compare/v0.1.10...v0.1.11
[0.1.10]: https://github.com/cyberark/conjur-api-python/compare/v0.1.9...v0.1.10
[0.1.9]: https://github.com/cyberark/conjur-api-python/compare/v0.1.8...v0.1.9
[0.1.8]: https://github.com/cyberark/conjur-api-python/compare/v0.1.7...v0.1.8
[0.1.7]: https://github.com/cyberark/conjur-api-python/compare/v0.1.6...v0.1.7
[0.1.6]: https://github.com/cyberark/conjur-api-python/compare/v0.1.5...v0.1.6
[0.1.5]: https://github.com/cyberark/conjur-api-python/compare/v0.1.4...v0.1.5
[0.1.4]: https://github.com/cyberark/conjur-api-python/compare/v0.1.3...v0.1.4
[0.1.3]: https://github.com/cyberark/conjur-api-python/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/cyberark/conjur-api-python/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/cyberark/conjur-api-python/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/cyberark/conjur-api-python/releases/tag/v0.1.0

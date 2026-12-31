# Changelog

Notable changes to this repository, newest first. Each PR adds a Changie
fragment under `.changes/unreleased/`; merging to `main` releases them.

## v0.4.0 - 2026-12-31

### Changed

* Node 26.15.1 and the MCP node package 2.1.3

## v0.3.0 - 2026-12-30

### Changed

* Dependency updates, and a change of the Dockerfile goes to the model review

## v0.2.2 - 2026-12-21

### Fixed

* Dependency updates: chore(node): lock file maintenance (#32)

## v0.2.1 - 2026-12-21

### Fixed

* Dependency updates: fix(node): update prettier to 3.10.3 (#29)

## v0.2.0 - 2026-12-21

### Added

* A tier file for the merge check and a CODEOWNERS file with the same owner-only paths, so that the reviewer App can review the agent pull requests here and a review ruleset can require the review of the owner on those paths (design 0011 of tnwks-coe).

## v0.1.5 - 2026-12-20

### Security

* The privacy check reads PRIVACY_TERMS from the environment privacy, which deploys from main and v* tags only, and a PR is checked by privacy-pr.yaml with the checker of main (app-repo-template v0.20.3).

## v0.1.4 - 2026-12-19

### Fixed

* Release: the caller passes RELEASE_APP_PRIVATE_KEY by name again, so the release job in the environment release gets its key.

### Security

* The release job takes RELEASE_APP_PRIVATE_KEY from the environment release, which deploys from main only, instead of a repository secret (github-workflows v1.17.0).

## v0.1.3 - 2026-12-14

### Fixed

* Dependency updates: chore(node): lock file maintenance (#18)

## v0.1.2 - 2026-12-07

### Fixed

* Dependency updates: fix(node): update prettier to 3.10.2 (#13)

## v0.1.1 - 2026-11-30

### Fixed

* Dependency updates: chore(container): update image docker.io/library/node to 4d00acb (#4)

## v0.1.0 - 2026-11-19

### Added

* The vault server image: the reference MCP file server 2.3.0 for the one directory /vault, served over Streamable HTTP on port 8080 by the official MCP TypeScript SDK (server 2.4.0, node 2.1.2) through a short wrapper. MCP on /mcp, a health path on /healthz that reads no file, 404 on other paths, a 2 MiB body limit, a refusal of requests with an Origin header, uid 1000, a read-only root file system, a clean stop on SIGTERM, and confineRoots on.

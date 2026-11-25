# Security notes for the July 2025 snapshot

The pins in [VERSIONS.lock](VERSIONS.lock) retain upstream behavior, including the security issues below. Keep this stack on loopback or in an isolated development network. Apply and verify fixes before exposing any service to untrusted users or the public internet.

| Advisory | Component and issue | Affected source in this checkout |
| --- | --- | --- |
| [CVE-2026-85619](https://www.cve.org/CVERecord?id=CVE-2026-85619) | Cloud 0.9.64 cross-workspace collaboration authorization | [libs/access-control/src/casbin/collab.rs](vendor/AppFlowy-Cloud/libs/access-control/src/casbin/collab.rs) |
| [CVE-2026-88898](https://www.cve.org/CVERecord?id=CVE-2026-88898) | Cloud 0.9.64 missing workspace authorization on bulk publish | [src/api/workspace.rs](vendor/AppFlowy-Cloud/src/api/workspace.rs), [src/biz/workspace/publish.rs](vendor/AppFlowy-Cloud/src/biz/workspace/publish.rs) |
| [CVE-2026-127203](https://www.cve.org/CVERecord?id=CVE-2026-127203) | Cloud 0.9.64 stored XSS in blob content type handling | [src/api/file_storage.rs](vendor/AppFlowy-Cloud/src/api/file_storage.rs) |
| [CVE-2026-130846](https://www.cve.org/CVERecord?id=CVE-2026-130846) | Web before 0.20.0 stored XSS in textarea measurement | [src/components/ui/textarea-autosize.tsx](vendor/AppFlowy-Web/src/components/ui/textarea-autosize.tsx) |

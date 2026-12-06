# Attribution and adaptation notice

`SKILL.md` is a Project Koios/Pi workflow adaptation informed by the Physlib community's
Apache-2.0-licensed skills at immutable revision
`101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd`:

- [handbook-alignment/SKILL.md](https://github.com/leanprover-community/physlib/blob/101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd/.agents/skills/handbook-alignment/SKILL.md)
  and its shared `protocol.md`;
- [guided-review/SKILL.md](https://github.com/leanprover-community/physlib/blob/101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd/.agents/skills/guided-review/SKILL.md);
- [physlib-alpha-api-map/SKILL.md](https://github.com/leanprover-community/physlib/blob/101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd/.agents/skills/physlib-alpha-api-map/SKILL.md).

The three skills, handbook protocol and handbook notice were also compared read-only against
remote `master` resolved to `be8a47ab47638078584ab48f876a1a9ed1ebeeb2`; all five files were
byte-identical to the pinned copies. This did not update any dependency or certify compatibility
of the newer Physlib source tree.

The workflow has been rewritten for this repository: local bounded review/crosswalk scope,
Pi-native skill discovery, repository-specific authority boundaries and affected-target validation.
Automatic fetch/clone/worktree/cleanup operations and GitHub posting instructions were removed.
Numeric alignment scoring was replaced by separate finding, technical-outcome and operator-request
enums. Technical assessment is not delegated to the operator as a substitute for agent review;
human/scientific acceptance remains distinct. No upstream report script or runtime service is copied.

## Upstream handbook notice

The inspiration for the upstream handbook-alignment skill came from the review rubrics of Tau Ceti:

- Source: <https://github.com/TauCetiProject/TauCetiReview/tree/8e92fb1278dd1056a6dfa3c7a9478b26e0d14140/rubrics>
- Commit: `8e92fb1278dd1056a6dfa3c7a9478b26e0d14140`
- License: Apache License 2.0.

Physlib's notice records the initial modification in
<https://github.com/leanprover-community/physlib/pull/1934> and a subsequent complete rewrite.
This attribution is retained without claiming that this adaptation executes those rubrics.

The Apache License 2.0 text is available in this repository's [LICENSE](../../../LICENSE) and
[Physlib's pinned LICENSE](https://github.com/leanprover-community/physlib/blob/101e93cf91f0304f5ab9bfbfdec6cebcc031f7cd/LICENSE).
No Physlib/Tau Ceti endorsement or human review is implied.

## Pi use and validation scope

Pi 1.6.1 supports project `.agents/skills/<name>/SKILL.md` directly. No `.claude` duplicate,
global configuration, extension, prompt package or tool registration is needed. Run `/reload` in
an existing Pi session, then `/skill:formal-lean-review <bounded review request>`.

Skill discovery/frontmatter and local link checks can establish loadability, not that all future
reviews will follow the instructions or that any mathematical result has been verified.

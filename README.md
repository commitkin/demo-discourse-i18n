# Discourse thread locale replay

The [spec](https://github.com/discourse/discourse/blob/21e00a3202eef80e337d13bb75900461df22aa64/spec/lib/i18n/config_spec.rb) and LICENSE.txt come unchanged from Discourse at 21e00a3202eef80e337d13bb75900461df22aa64. [PR 43363](https://github.com/discourse/discourse/pull/43363) added this example with the rollback. This is a retrospective replay.

Use Ruby 3.4.7 from that lockfile, install the reduced bundle and run `bundle exec rspec spec/lib/i18n/config_spec.rb`. The helper loads i18n and makes en and zh_CN available in place of Rails boot. The test sets both the default and explicit locale itself. This covers one Thread.new assertion only. It does not exercise requests, UI, or other Discourse code.

The RSpec components match the downstream versions. The original rollback changed both i18n (1.15.2 to 1.14.8) and concurrent-ruby (1.3.8 to 1.3.7). Here concurrent-ruby stays at 1.3.8. The lock selects the released 1.14.8 for standalone use. Commitkin substitutes each packaged source build, both still labeled 1.14.8.

[Demo producer](https://github.com/commitkin/demo-i18n-discourse) main packages ruby-i18n/i18n at 0a04c9802d373cf68b18172f672fb5d9a978e1e3. The fiber-storage branch packages 6ef9bb26597d55268851ad0c3a65a5990867dc51, the merge of [#731](https://github.com/ruby-i18n/i18n/pull/731). Both include only the unmodified gemspec and files it ships.

## Evidence

- [Commitkin comparison](demo/evidence/commitkin.log) from [the production check](https://github.com/commitkin/demo-i18n-discourse/pull/1/checks?check_run_id=151110576708). The dependency digest stays constant. Each installed gem matches the corresponding artifact.
- [Separate rollback](demo/evidence/rollback.log) uses the released gems on macOS arm64 instead of Linux x86-64.
- [Local trace](demo/evidence/trace.log) lists upstream SHAs, local gem SHA-256 values and RSpec output with shortened paths. For each revision we built i18n.gemspec, installed the gem into a separate directory and put it first on GEM_PATH for the same spec on Ruby 3.4.7. The first feature commit 6316c2a already fails where b0fffb8 passes. On the main branch 0a04c98 passes and 6ef9bb2 fails twice. Both sides of [#736](https://github.com/ruby-i18n/i18n/pull/736) fail (78fa20a and 94891ca). That later change touched the Ruby requirement and CI. See also [issue #742](https://github.com/ruby-i18n/i18n/issues/742).

# SmartMart V1 — Risk Log

| ID | Risk Description | Likelihood | Impact | Status | Resolution |
|----|-----------------|-----------|--------|--------|-----------|
| R001 | PostgreSQL installation fails on Mac | High | High | ✅ Resolved | Switched from Homebrew to Postgres.app |
| R002 | Port conflict on 5432 | High | Medium | ✅ Resolved | Used port 5433 via Postgres.app |
| R003 | Forgotten PostgreSQL password | Medium | High | ✅ Resolved | Edited pg_hba.conf trust + ALTER USER |
| R004 | CSV locale format issues (European decimals) | High | High | ✅ Resolved | Fixed using Python regex before import |
| R005 | Large file slow import | Low | Medium | ✅ Mitigated | Used COPY command — fast bulk load |
| R006 | Query performance on 185K rows | Low | Medium | ✅ Mitigated | Added 6 indexes on key columns |
| R007 | Data loss during cleaning | Low | High | ✅ Mitigated | Kept original CSV, saved clean copy separately |
| R008 | PgAdmin connection failure | Medium | Medium | ✅ Resolved | Corrected port to 5433 and set password |
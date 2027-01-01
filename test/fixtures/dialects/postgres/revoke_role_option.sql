-- Revoke one option of a role membership, and keep the membership.
-- https://www.postgresql.org/docs/current/sql-revoke.html
REVOKE ADMIN OPTION FOR analysts FROM dana;
REVOKE INHERIT OPTION FOR analysts FROM dana;
REVOKE SET OPTION FOR analysts FROM dana;
REVOKE ADMIN OPTION FOR "Data Team" FROM dana, CURRENT_USER CASCADE;
REVOKE SET OPTION FOR analysts FROM SESSION_USER RESTRICT;

-- The option names are still valid as role names.
REVOKE admin FROM dana;
REVOKE ADMIN OPTION FOR admin FROM dana;

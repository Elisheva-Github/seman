evtname	evtevent	evttags	evtenabled	function_name
ensure_rls	ddl_command_end	["CREATE TABLE","CREATE TABLE AS","SELECT INTO"]	O	rls_auto_enable()
issue_graphql_placeholder	sql_drop	["DROP EXTENSION"]	O	set_graphql_placeholder()
issue_pg_cron_access	ddl_command_end	["CREATE EXTENSION"]	O	grant_pg_cron_access()
issue_pg_graphql_access	ddl_command_end	["CREATE EXTENSION"]	O	grant_pg_graphql_access()
issue_pg_net_access	ddl_command_end	["CREATE EXTENSION"]	O	grant_pg_net_access()
pgrst_ddl_watch	ddl_command_end	null	O	pgrst_ddl_watch()
pgrst_drop_watch	sql_drop	null	O	pgrst_drop_watch()

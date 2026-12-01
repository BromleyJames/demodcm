# demodcm
Demo DCM Project

Sample `~/.snowflake/connections.toml`, using PAT:

```toml
[prod]
account = "SILYFNJ-WR27353"
user = "joe.bloggs@GMAIL.COM"
authenticator = "PROGRAMMATIC_ACCESS_TOKEN"
token_file_path = "/Users/joebloggs/.snowflake/pat_prod.txt"
role = "DCM_DEPLOYER"
warehouse = "MANAGEMENT_WH"
database = "MANAGEMENT_DB"
schema = "DCM"

[dev]
account = "SILYFNJ-DEV"
user = "joe"
authenticator = "PROGRAMMATIC_ACCESS_TOKEN"
token_file_path = "/Users/joebloggs/.snowflake/pat_dev.txt"
role = "DCM_DEPLOYER"
warehouse = "MANAGEMENT_WH"
database = "MANAGEMENT_DB"
schema = "DCM"

```
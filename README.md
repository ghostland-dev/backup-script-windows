# Website backup script

A shell script that backs up one website: its Apache virtual host, its files and its MySQL database, in a single dated archive. It runs on Linux, or on Windows with WSL.

## Features

- One settings file for each site
- Database dump included in the archive
- Stops at the first error and removes its temporary files

## Tech stack

Bash, `mysqldump`, `tar`.

## Getting started

Copy a settings file, change its values, then run the script:

```bash
cp env.shop env.mysite
./backup.sh env.mysite
```

| Setting | Meaning |
|---------|---------|
| `FQDN` | Name of the site, used in the file name |
| `destination_backup` | Folder that receives the archives |
| `vhost` | Apache virtual host file |
| `website_files` | Folder of the site |
| `dbname`, `db_login`, `db_pwd` | Database and account |

Keep real passwords out of git.

## Author

**Ismail Mouyahada**, software and DevOps engineer

- [GitHub](https://github.com/ghostland-dev)
- [LinkedIn](https://www.linkedin.com/in/ismail-mouyahada/)
- [Website](https://www.ismail-mouyahada.com)

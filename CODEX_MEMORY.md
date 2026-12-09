# Project notes for Codex

- Run Laravel Artisan commands through `art` so they use this project's container runtime (for example, `art route:list`).
- Create and edit source files directly with filesystem editing tools. Do not generate or overwrite files through `art`/Artisan: container-created files can get ownership and permission problems in the workspace.

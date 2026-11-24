---
Date: '{{ .Date }}'
Draft: true
Title: '{{ replace .File.ContentBaseName "-" " " | title }}'
---
# {{ replace .File.ContentBaseName "-" " " | title }}


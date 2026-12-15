# requires-modules: abpen_sb
# intl (the version list includes the abpen_sb module): the rest of this file is in intl.hurl

GET {{base_url}}/intl/en
HTTP 200
[Asserts]
body contains "[\"abpen_sb\",\"Apostolic Bible Polyglot English Text"

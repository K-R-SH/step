# requires-modules: ESV_th
# pages (home page default version ESV): the rest of this file is in pages.hurl

# Default page: passage shown in the default version. Only the title pattern is checked
# (the title contains licensed text for the default version).
GET {{base_url}}/
HTTP 200
[Asserts]
header "Content-Type" == "text/html;charset=UTF-8"
body startsWith "<!DOCTYPE html"
xpath "string(//title)" matches "^Gen 1 \\| ESV \\| STEP \\| "

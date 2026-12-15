# requires-modules: ESV_th,NIV
# getPlainTextPreview (requests that need modules beyond KJV, OSHB, LXX_th and THOT): the rest of this endpoint is in getPlainTextPreview.hurl

# licensed text (ESV_th): body checked by hash
GET {{base_url}}/rest/bible/getPlainTextPreview/ESV_th/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isString
sha256 == hex,2c0a7bc97bf8faf8e877351d4d49338f8d87d2d79b58174f5226e6d5b104c9de;

# licensed text (NIV): the module is locked, the preview is empty (pinned)  [pinned-bug]
GET {{base_url}}/rest/bible/getPlainTextPreview/NIV/John.3.16
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isString
jsonpath "$" == ""

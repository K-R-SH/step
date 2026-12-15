# Cross-cutting: GET and POST give identical bodies
# Layers: contract (same status and headers), golden values (identical body hash), error cases (identical error).

GET {{base_url}}/rest/bible/getPlainTextPreview/KJV/John.3.16
HTTP 200
[Captures]
get_body: body
[Asserts]
header "step-version" exists

POST {{base_url}}/rest/bible/getPlainTextPreview/KJV/John.3.16
HTTP 200
[Asserts]
header "step-version" exists
header "step-language" == "en"
body == {{get_body}}

GET {{base_url}}/rest/bible/getBibleText/NOSUCH/John.3.16
HTTP 200
[Captures]
get_error: body

POST {{base_url}}/rest/bible/getBibleText/NOSUCH/John.3.16
HTTP 200
[Asserts]
body == {{get_error}}
jsonpath "$.errorMessage" == "The Bible / Commentary with initials NOSUCH could not be found."

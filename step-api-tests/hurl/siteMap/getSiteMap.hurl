# siteMap/getSiteMap: the site map as a base64 JSON string
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# [pinned-bug] the site base URL is set only when /sitemap_version*.xml is requested first; before that the REST method
# returns "null" in front of each link. Request the XML route once so this file does not depend on file order.
GET {{base_url}}/sitemap_version_1.xml
HTTP 200

# contract and golden: body is a JSON string, base64 of the sitemap XML
GET {{base_url}}/rest/siteMap/getSiteMap
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$" isString
jsonpath "$" startsWith "PD94bWwgdmVyc2lvbj0iMS4wIiBlbmNvZGluZz0iVVRGLTgiPz48dXJsc2V0"
jsonpath "$" base64Decode charsetDecode "utf-8" contains "https://www.stepbible.org/version.jsp?version=KJV"

# error: unexpected argument
GET {{base_url}}/rest/siteMap/getSiteMap/x
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.errorMessage" isString
body startsWith "{\"errorMessage\":"
jsonpath "$.errorMessage" == "An unexpected error has occurred. Please try again. If this problem continues, please contact the STEP team to investigate this further."

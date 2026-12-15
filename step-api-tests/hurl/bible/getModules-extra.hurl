# requires-modules: ChiUn,ChiUns
# getModules (needs both Chinese modules): the rest of this endpoint is in getModules.hurl

# allVersions=true (current behaviour: only the two Chinese modules, pinned)  [pinned-bug]
GET {{base_url}}/rest/bible/getModules/true
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.versions" exists
jsonpath "$.versions" isCollection
jsonpath "$.languageCode" exists
jsonpath "$.languageCode" isString
jsonpath "$.languageName" exists
jsonpath "$.languageName" isString
jsonpath "$.languageCode" == "en"
jsonpath "$.languageName" == "English"
jsonpath "$.versions" count == 2
jsonpath "$.versions[0].initials" == "ChiUn"
jsonpath "$.versions[1].initials" == "ChiUns"

# module/getQuickInfo: lexicon and morphology details (3 to 5 arguments)
# Layers: contract (status, headers, JSON shape), golden values, error cases.

# pinned: an unknown version is ignored, the lexicon entry is still returned  [pinned-bug]
GET {{base_url}}/rest/module/getQuickInfo/NOSUCH/John.3.16/G0025
HTTP 200
[Asserts]
header "Content-Type" == "application/json;charset=UTF-8"
header "step-version" matches "^[0-9]+\\.[0-9]+"
header "step-language" == "en"
jsonpath "$.morphInfos" exists
jsonpath "$.morphInfos" isCollection
jsonpath "$.vocabInfos" exists
jsonpath "$.vocabInfos" isCollection
jsonpath "$.vocabInfos[0].strongNumber" == "G0025"

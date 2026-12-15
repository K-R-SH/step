# requires-modules: ChiUn,ChiUns,CPDV,ESV_th,FreSeg21,NIV,NIVUK,SBLG_th,SpaRV1909,abpen_sb,abpgk_sb
# getAllModules (the full 15-module bundle, in order): the rest of this file is in getAllModules.hurl

GET {{base_url}}/rest/module/getAllModules
HTTP 200
[Asserts]
jsonpath "$" count == 15
jsonpath "$[0].initials" == "abpen_sb"
jsonpath "$[1].initials" == "CPDV"
jsonpath "$[2].initials" == "ESV_th"
jsonpath "$[3].initials" == "KJV"
jsonpath "$[4].initials" == "NIV"
jsonpath "$[5].initials" == "NIVUK"
jsonpath "$[6].initials" == "abpgk_sb"
jsonpath "$[7].initials" == "LXX_th"
jsonpath "$[8].initials" == "SBLG_th"
jsonpath "$[9].initials" == "ChiUn"
jsonpath "$[10].initials" == "ChiUns"
jsonpath "$[11].initials" == "FreSeg21"
jsonpath "$[12].initials" == "OSHB"
jsonpath "$[13].initials" == "THOT"
jsonpath "$[14].initials" == "SpaRV1909"

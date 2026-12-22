import jsony

doAssertRaises(JsonError):
  discard "{invalid".fromJson()

doAssertRaises(JsonError):
  discard "{a:}".fromJson()

doAssertRaises(JsonError):
  discard "1.23.23".fromJson()

# A high surrogate escape cut off before its low surrogate pair.
doAssertRaises(JsonError):
  discard "\"\\ud800".fromJson(string)

doAssertRaises(JsonError):
  discard "\"\\ud800\\".fromJson(string)

doAssertRaises(JsonError):
  discard "\"\\ud800\\u".fromJson(string)

doAssertRaises(JsonError):
  discard "\"\\ud800\\udc".fromJson(string)

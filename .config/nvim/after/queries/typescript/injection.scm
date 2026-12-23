; extends

(call_expression
  function: (identifier) @_id (#eq? @_id "code")
  arguments: (template_string
			   (string_fragment) @injection.content
			   (#set! injection.language "javascript")))

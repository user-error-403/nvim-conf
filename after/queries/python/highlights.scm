; extends
;
; `; extends` line required for Neovim > 0.13 loads one base query and only
; treats other files as extensions when they declare it.
;
; [ Correctly display with ty LSP semantics now ]
;
; Override upstream rule for constants (Only start with letters) to allow
; leading with single underscore ex: _CONSTANTS_
; ((identifier) @constant
;   (#lua-match? @constant "^_?[A-Z][A-Z0-9_]*$")
;   (#set! priority 110))

;
; custom colors for each delimiter
(["(" ")"] @punctuation.bracket.round (#set! priority 110))
(["[" "]"] @punctuation.bracket.square (#set! priority 110))
(["{" "}"] @punctuation.bracket.curly (#set! priority 110))


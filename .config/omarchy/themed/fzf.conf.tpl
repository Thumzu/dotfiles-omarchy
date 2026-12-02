# fzf colors from the current Omarchy theme. bg is -1 so the terminal's own
# background (and its transparency) shows through.
--color={{ mode }}
--color=fg:{{ foreground }},bg:-1,hl:{{ accent }}
--color=fg+:{{ bright_foreground }},bg+:{{ selection }},hl+:{{ bright_green }}
--color=gutter:-1,border:{{ muted }},label:{{ foreground }},header:{{ muted }},info:{{ muted }}
--color=prompt:{{ accent }},pointer:{{ accent }},marker:{{ yellow }},spinner:{{ accent }},query:{{ foreground }}

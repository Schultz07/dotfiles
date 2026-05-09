PROMPT='%(?:%{%F{#446f4c}%}(´• ω •\`%)%{%f%} :%{$fg_bold[red]%}(´• ⌒ •\`%)%{%f%} )%{%F{#feebdc}%}%c%{%f%} %{%F{#446f4c}%}%*%{%f%} '
PROMPT+=' $(git_prompt_info)'

ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg_bold[blue]%}git:(%{$fg[red]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%} "
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg[blue]%}) %{$fg[yellow]%}%1{✗%}"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg[blue]%})"

# Check Existing Org Mode 

## Check The Loaded Org Mode Inside emacs' Echo Area

1. Open emacs with `emacs -nw`.
2. Press `M-x`
3. And run `org-version`.
4. The echo area at the bottom displays the exact version (e.g., Org mode version x.x.x) and the directory path it loaded from.

## Check The Loaded Org Mode Inside emacs' Buffer

1. Open emacs with `emacs -nw`.
2. Press `C-u M-x`
3. And run `org-version`.

## Check The Loaded Org Mode Inside emacs' Help Buffer

1. Inside emacs `C-h P`
2. After `Describe package`, type `org`.
3. A **Help** buffer opens showing the Status (built-in or installed), Version, and Source path.

## Found In emacs Package List

1. Press `M-x`, 
2. then type `list-packages`
3. Search with `C-s`, then to every search next again press `C-s`.
4. To every previous search press `C-r`.


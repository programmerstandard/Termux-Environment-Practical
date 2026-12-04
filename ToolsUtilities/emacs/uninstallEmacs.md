
# Show An Installed Emacs As Termux Package 

```bash
pkg show -a <package-name> | grep Install 
```

If you get output similar like the output below, you can continue to the next uninstall step.

```
APT-Manual-Installed: yes
```


# Uninstall emacs Binaries

```bash
pkg uninstall emacs
```
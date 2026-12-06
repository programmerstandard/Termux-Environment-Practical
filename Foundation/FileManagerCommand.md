# File Management In Termux

## List Files And Directories

```
ls
```

## List Files And Directories In Certain Directory

```
ls <directory-path>
```

## Show Current Directory Path

```
pwd
```

## Change Directory

```
cd <directory-path>
```

## Go Back To Parent Directory: 

```
cd ..
```

## Go To The Root Directory

```
cd /
```

## Go To Home Directory

```
cd ~
```

## Create The Directory

```
mkdir <directory_name>
```

## Remove The Directory

remove an empty directory

```
rmdir <directory_name>
```

## Copy File

copy a file from source path to the destination path

```
cp <source> <destination>
```

## Move Or Rename Files And Directory

Move or rename a file and directory from source path to destination path.

```
mv <source> <destination>
```

## Delete Files

delete a file.

```
rm <file_name>
```

## View Contents Of A File

For View Contents Of A File, read [viewFiles.md](viewFiles.md)

## Create An Empty File

```bash
touch <file_name.extension>
```

## Modify File Permissions 

```bash
chmod <permission-symbol-or-numeric> <file-name.extension>
```

## Check File Permissions

```bash
ls -l <file-name.extension>
```

## Check An Entire Directory Permissions

```bash
ls -ld <directory-name/>
```

## Get Files Count In Current Directory A

```bash
ls -la . | egrep -c "^-" | xargs -i echo '{} files'
```

## Get Files Count In Current Directory B

```bash
find . -maxdepth 1 -type f | wc -l | xargs -i '{} files'
```

**Expected Output**

```
100 files
```

**Note:** The output number depend on your files count in your current directory.
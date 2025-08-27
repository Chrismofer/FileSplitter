# File Splitter Batch Script

A super simple batch script that splits all files in the current folder into two folders: `odd` and `even`. 
I use it to split large datasets in half quickly 

## How to Use

- Always work from a backup of your files to prevent data loss in case a critical error occurs.

1. Place `FileSplitter.bat` in the folder containing only the files you want to split.
2. Double-click `FileSplitter.bat` to run it, or right-click and select "Run as administrator" if needed.
3. The script will create two folders, `odd` and `even`, and move every other file into them.
4. When finished, a message will appear. Press any key to close the window.

- All files in the folder (except the script itself) will be moved.
- The order of files is determined by the default sorting of the `dir /b` command (usually ASCII alphanumeric order).

## Variations

- To split only certain file types (e.g., only `.jpg`), edit the line `for %%F in (*.*) do (` to `for %%F in (*.jpg) do (`.
- **Recursive splitting:** To split files in subfolders as well, replace `for %%F in (*.*) do (` with `for /R %%F in (*.*) do (`. (Note: This will move files from subfolders into the main `odd`/`even` folders.)
- **Dry run:** To see what would be moved without actually moving files, replace `move` with `echo move` in the script.
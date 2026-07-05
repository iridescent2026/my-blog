@echo off
cd /d C:\Users\12169\Desktop\my-blog
echo Uploading files to server...
echo Password: partner2026
scp -r ./* partner@124.220.64.29:~/my-blog/
echo Upload complete!
pause
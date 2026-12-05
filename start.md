python3 server.py 
and open 
localhost:8765


--
cd "/Users/sam/Downloads/gym go"
python3 server.py


-------
Then open http://localhost:8765 on your Mac, or http://192.168.1.19:8765 on your phone (same Wi-Fi). Downloads from inside the app work right away, because the server finds yt-dlp on your Mac by itself (~/Library/Python/3.14/bin/yt-dlp). There's nothing extra to install. Press Ctrl+C to stop the server.

Other options:

Download one video straight from the terminal, without opening the app:

python3 server.py --download "https://www.youtube.com/watch?v=..." --id incline-db-curl
Use a different port: python3 server.py --port 9000
Fix videos that freeze on iPhone: python3 server.py --fix-videos. Your Mac doesn't have ffmpeg, and this fix probably needs it. Install it with brew install ffmpeg if you want to use it.
# Show what plays on Discord

Zephon can show the song and its artist on your Discord profile as *Listening*, with a bar while it plays
at its usual speed. Discord wants every program to have an application of its own there, and Zephon has
none yet, so for now you give it one of yours: make one in the
[Discord Developer Portal](https://discord.com/developers/applications), whose name is what your
profile will say, and start Zephon with its Application ID:

```sh
ZEPHON_DISCORD_APP_ID=123456789012345678 zephon
```

*Show the song on Discord* then stands under Settings, Desktop, and is off until you turn it on. Who
builds Zephon can put the number into `APPLICATION_ID` in `crates/zephon-desktop/src/discord.rs` instead.

It is cleared when the music pauses, while *Private listening* is on, and when Zephon ends. Zephon talks
only to the Discord on this computer. Covers of YouTube Music and Apple Music go along as their
address; songs of your own files and servers go without a picture.

# Bars and scripts

These words steer the Zephon that is open, for keys of the desktop, bars and scripts, as in
`zephon --next`. In the Flatpak they stand behind `flatpak run app.zephon.player`.

| Word | What it does |
|---|---|
| `--play-pause`, `--next`, `--previous` | What they say |
| `--play WORDS`, `--play LINK` | Play the first song with these words, from your library or else from YouTube Music, or what a link leads to |
| `--play` | Go on playing. With an empty queue it goes on with what you heard last, or else plays your liked songs or your library, as the play button, Space and the media key do |
| `--queue WORDS`, `--queue LINK` | Put it at the end of the queue |
| `--volume 40`, `+5`, `-5` | Set the volume, in percent |
| `--seek 1:30`, `+10`, `-10` | Go to a place in the song |
| `--like`, `--shuffle` | The other way round, or `on` or `off` |
| `--repeat` | The next way, or `off`, `all` or `one` |
| `--show` | Bring the window to the front |
| `--quit` | End Zephon, and wait until it has ended |
| `--status` | Say what plays, as a line of JSON |
| `--follow` | Say it again whenever it changes, until it is stopped |

## What it says

A line has `status` (`playing`, `paused`, `loading`, `stopped`, `failed` or `closed`), `title`,
`artist`, `album`, `cover`, `position` and `length` in seconds, `volume`, `muted`, `shuffle`, `repeat`,
`liked` and `queue`, and `text`, `tooltip` and `class` for bars.

## In Waybar

```jsonc
"custom/zephon": {
    "exec": "zephon --follow",
    "return-type": "json",
    "escape": true,
    "on-click": "zephon --play-pause",
    "on-scroll-up": "zephon --volume +5",
    "on-scroll-down": "zephon --volume -5"
}
```

`--follow` goes on while Zephon is closed and reports it when it opens. All of this goes over the bus of
your own session, which no other person on the computer can reach.

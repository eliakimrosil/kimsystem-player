# 🎵 KimSystem Player & Audio Subsystem

> Complete hardware-accelerated audio suite and YouTube music streamer for **KimSystem** (Arch Linux on Android via PRoot).

[![Platform](https://img.shields.io/badge/Platform-KimSystem%20%7C%20Android%20PRoot-orange.svg)](#)
[![Audio](https://img.shields.io/badge/Audio-48kHz%20Stereo%20AudioTrack-blue.svg)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## 🌟 Overview

Running Linux in Android containers (PRoot/Termux) normally suffers from a lack of raw `/dev/snd` ALSA devices due to Android kernel SELinux restrictions. 

**KimSystem Player** bridges Linux userspace tools directly to Android's native audio hardware across two high-performance tiers:
1. **Tier 1 (HTTP Bridge on `127.0.0.1:48292`)**: Direct Android `MediaPlayer`, native `TextToSpeech`, and system stream volume controls.
2. **Tier 2 (Real-Time PCM Sink on `127.0.0.1:48293`)**: Ultra-low-latency 48kHz 16-bit stereo `AudioTrack` sink with automated PulseAudio pipe-sink bridging.

Includes **`play-yt`**, a lightweight CLI player that searches YouTube, resolves the best audio stream, displays system toasts & notifications, and plays music in the background through your phone's speakers.

---

## 🚀 One-Line Installation (For Other Devices)

On any new KimSystem installation or other device, run:

```bash
curl -fsSL https://raw.githubusercontent.com/eliakimrosil/kimsystem-player/main/install.sh | bash
```

Or clone and install locally:

```bash
git clone https://github.com/eliakimrosil/kimsystem-player.git ~/Projects/kimsystem-player
cd ~/Projects/kimsystem-player
./install.sh
```

---

## 🎧 Command Reference & Examples

### 1. YouTube Music Streamer (`play-yt`)
Instantly search and stream music from YouTube in the background:

```bash
# Play by song title or artist
play-yt "calvin harris outside"
play-yt "daft punk get lucky"

# Play directly from a YouTube link
play-yt "https://www.youtube.com/watch?v=kXYiU_JCYtU"
```

### 2. Hardware Media Player (`kimsystem-media-player`)
Hardware-accelerated playback for local files and remote HTTP/HTTPS streams:

```bash
# Play local audio or remote URL
kimsystem-media-player play /sdcard/Download/song.mp3
kimsystem-media-player play "https://example.com/stream.mp3"

# Playback controls
kimsystem-media-player pause
kimsystem-media-player resume
kimsystem-media-player stop
kimsystem-media-player seek 45       # Seek to 45 seconds
kimsystem-media-player volume 80     # Set player volume (0-100)
kimsystem-media-player status        # Get live playback JSON
```

### 3. Android System Volume (`kimsystem-volume`)
Inspect and adjust real Android OS volume streams:

```bash
kimsystem-volume                    # View all volume levels
kimsystem-volume music 80           # Set media/music volume to 80%
kimsystem-volume notification 50    # Set notification volume
kimsystem-volume alarm 100          # Set alarm volume
```

### 4. Text-To-Speech Synthesizer (`kimsystem-tts`)
Speak text through Android's TextToSpeech engine:

```bash
kimsystem-tts "System update completed."
echo "Temperature warning" | kimsystem-tts -p 1.1 -r 0.95
```

### 5. Real-Time PCM & PulseAudio Bridge (`kimsystem-audio`)
Real-time 48kHz 16-bit stereo PCM AudioTrack sink:

```bash
kimsystem-audio status              # Check bridge and PCM sink status
kimsystem-audio test                # Play test harmonic chime
kimsystem-audio play song.wav       # Stream audio file in real time via ffmpeg
kimsystem-audio setup-pulse         # Bridge PulseAudio to the native PCM sink
```

---

## 🏛 Architecture

```mermaid
flowchart TD
    subgraph KimSystemLinux ["Arch Linux (PRoot)"]
        CLI["play-yt / mpv / paplay"]
        PULSE["PulseAudio Server"]
        CLI -->|Streams audio| PULSE
        CLI -->|HTTP API calls| BRIDGE_HTTP["HTTP API Bridge (:48292)"]
        PULSE -->|Raw PCM / FIFO| SINK_TCP["Real-Time PCM Socket (:48293)"]
    end

    subgraph AndroidHost ["Android OS Host"]
        API_SERVER["KimSystemApiServer"]
        PCM_SERVER["KimSystemAudioServer"]
        AUDIO_TRACK["Android AudioTrack (48kHz Stereo)"]
        MEDIA_PLAYER["Android MediaPlayer"]
        TTS["Android TextToSpeech"]
        SPEAKER["Hardware Speakers / Headphones"]

        BRIDGE_HTTP --> API_SERVER
        SINK_TCP --> PCM_SERVER
        PCM_SERVER --> AUDIO_TRACK
        API_SERVER --> MEDIA_PLAYER
        API_SERVER --> TTS
        AUDIO_TRACK --> SPEAKER
        MEDIA_PLAYER --> SPEAKER
        TTS --> SPEAKER
    end
```

---

## 📦 Included Files

| File | Description |
| :--- | :--- |
| [`bin/play-yt`](bin/play-yt) | YouTube streamer with query search and notification integration |
| [`bin/kimsystem-media-player`](bin/kimsystem-media-player) | Hardware-accelerated MediaPlayer controller |
| [`bin/kimsystem-audio`](bin/kimsystem-audio) | Low-latency PCM sink client & PulseAudio setup |
| [`bin/kimsystem-volume`](bin/kimsystem-volume) | System stream volume adjuster |
| [`bin/kimsystem-tts`](bin/kimsystem-tts) | Native Android TTS synthesis client |
| [`install.sh`](install.sh) | Self-contained one-line / local installer |
| [`uninstall.sh`](uninstall.sh) | Clean uninstaller script |

---

## 🛠 Dependencies

The installer will automatically install all missing dependencies via `pacman`:
- `yt-dlp`: For YouTube metadata and stream extraction.
- `ffmpeg`: For real-time PCM audio encoding and transcode.
- `pulseaudio`: For standard Linux audio server bridging.
- `curl`: For communicating with the KimSystem IPC bridge.

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).

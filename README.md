# Homebrew tap for Bloodflow

[Bloodflow](https://github.com/hiftikha/bloodflow) is a video library and CLI built in Blood. Install it on Apple silicon with macOS 15 or later and [Homebrew](https://brew.sh) in `/opt/homebrew`.

```sh
brew install hiftikha/tap/bloodflow
bloodflow --version
```

Homebrew installs FFmpeg and Python alongside Bloodflow. Source builds fetch the pinned Blood compiler automatically. The `ffmpeg` command stays available.

## Try it

Use your own local SDR video and choose new file paths for outputs.

```sh
bloodflow encode input.mov output.mp4 --hardware --bitrate 6M
bloodflow decode output.mp4
bloodflow decode output.mp4 frames.y4m
```

The first command creates an H.264 MP4 with VideoToolbox. The second checks all video frames. The last exports the decoded pictures without audio and requires a constant frame rate.

The C header and shared library are installed under `$(brew --prefix bloodflow)`. See the [codec guide](https://notfortext.com/bloodflow/workflows.html#encode-and-decode) and [source repository](https://github.com/hiftikha/bloodflow) for examples and constraints.

## Maintain your installation

```sh
brew update
brew upgrade hiftikha/tap/bloodflow
brew test hiftikha/tap/bloodflow
```

Remove the CLI and library with `brew uninstall bloodflow`. Use `brew untap hiftikha/tap` to remove the tap.

[Formula](Formula/bloodflow.rb) · [Report an issue](https://github.com/hiftikha/bloodflow/issues) · [MIT license](LICENSE)

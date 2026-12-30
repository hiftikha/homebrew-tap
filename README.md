# Homebrew tap for Bloodflow

[Bloodflow](https://github.com/hiftikha/bloodflow) is a video library and CLI built in Blood. Install it on Apple silicon with macOS 15 or later and [Homebrew](https://brew.sh) in `/opt/homebrew`.

```sh
brew install hiftikha/tap/bloodflow
bloodflow --version
```

Homebrew installs FFmpeg and Python alongside Bloodflow. A precompiled package is available for Apple silicon on macOS Tahoe. Source builds fetch the pinned Blood compiler automatically. The `ffmpeg` command stays available.

## Try it

Use your own local SDR video and choose new file paths for outputs.

```sh
bloodflow encode input.mov output.mp4 --hardware --bitrate 6M
bloodflow decode output.mp4
bloodflow decode output.mp4 frames.y4m
```

The first command creates an H.264 MP4 with VideoToolbox. The second checks all video frames. The last exports the decoded pictures without audio and requires a constant frame rate.

## Use the library

Run the included C example against the installed header and shared library.

```sh
prefix="$(brew --prefix bloodflow)"
cc "$prefix/share/bloodflow/examples/codec.c" -I"$prefix/include" \
  -L"$prefix/lib" -Wl,-rpath,"$prefix/lib" -lhflow -o codec
./codec input.mov checked.mp4
```

The same prefix contains a Blood example under `share/bloodflow/examples`, the Node client with TypeScript declarations under `share/bloodflow/node` and the Python client under `libexec/bloodflow`. To try the Python client, run the following from the directory containing `output.mp4`.

```sh
PYTHONPATH="$(brew --prefix bloodflow)/libexec/bloodflow" \
  python3 -c 'import bloodflow as bf; print(bf.decode("output.mp4"))'
```

See the [codec guide](https://notfortext.com/bloodflow/workflows.html#encode-and-decode) and [source repository](https://github.com/hiftikha/bloodflow) for examples and constraints.

## Maintain your installation

```sh
brew update
brew upgrade hiftikha/tap/bloodflow
brew test hiftikha/tap/bloodflow
```

Remove the CLI and library with `brew uninstall bloodflow`. Use `brew untap hiftikha/tap` to remove the tap.

[Formula](Formula/bloodflow.rb) · [Report an issue](https://github.com/hiftikha/bloodflow/issues) · [MIT license](LICENSE)

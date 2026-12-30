# ProAudio Tap (third-party tap to be used with [homebrew](https://brew.sh)

Some cask formulae of pro audio software.


> [!CAUTION]
> Formulae tested against Golden Gate (macos 27.3) only

Formule that are intended for private downloaded installer copies are labled as `formula-name@prv[version]`, intending to support installers that are downloadable only after purchase or requires login.

## Using @prv Formulae

### Requirements
* Your own HTTP server serving your installer archive (e.g. Lighttpd with mod_dirlisting)
* Sorted with folder structure below: 
  `http://my-http-server.lan/[a-z]/cask-name/v{#version}/filename_as_downloaded.zip`


### Configuration:
After running brew tap `resonative/proaudio`, create the json file with wither command below or manually:

```
brew prvarchiveurl --url="http://my-downloaded-installers.lan"
```

This command will create json file under `#{HOMEBREW_PREFIX}/etc/resonative/homebrew-audio/prvinstallerhelper.json`

```
{
  "server": "http://my-downloaded-installers.lan"
}
```

## "Unmaintained" folder
These are casks currently working but will either be updated or removed.

## How do I install these formulae/use the tap?

See [official documentation](https://docs.brew.sh/Taps)
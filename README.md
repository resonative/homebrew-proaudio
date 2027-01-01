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

## About Audio Plug-in Versions
Different vendor handles major plug-in versions differently. Some completely relace the old one, while others has new vst id allowing old & new runing side-by-side. Some examples:

| Old ver name     | old ver no. | New ver name            | New ver no.         |
| ---------------  | ----------  | ----------------------- | ------------------- |
| tal-sampler.vst3 | 4.9.5       | tal-sampler.vst3 (same) | 5.0.3 (continuing)  |
| aalto.vst3       | 1.9.5       | aalto2.vst3 (diff)      | 2.0.3 (continuing)  |
| soothe2.vst3     | 1.3.3       | sooth3.vst3 (diff)      | 1.1.2 (restarted)   |  


For organization purpose:

* If new major version is part of versioning, cask containing the latest release will be named without major version number, regardless if the VST artifact (`*.vst3`) is named the same or not
> ex. Aalto2 will use `madronalabs-aalto` token
* If new major version is not part of versioning (ala `soothe`), cask with the latest release will be named with the major version number
> ex. Soothe3 will use `oeksound-soothe3` token, not `oeksound-soothe`

Other exceptions will be handled case-by-case basis for now.
<table>
  <tr>
    <td><img src="1.png"></td>
    <td><img src="2.png"></td>
    <td><img src="3.png"></td>
  </tr>
</table>

# Kuroki
The instructions in here will help you make your OS look like the screenshots. You can follow these instructions to the letter, or modify them along the way, it's your call.

I do not provide support for these, if it doesn't work, you'll have to troubleshoot stuff on your side (if you know me, feel free to reach out though :3)

## 🖥️ Overview

| Category | Choice |
|----------|--------|
| WM/DE | KWin/KDE |
| Icon Theme | YAMIS |
| Cursor Theme | Hackneyed |
| Distro | OpenSUSE |
| Terminal | Konsole |
| Shell | zsh |
| Font | Source Sans 3 |
| Bar/Panel | KDE Panel |
| Launcher | KDE App Launcher |
| Editor | VSCodium |
| File Manager | KDE Dolphin |

## 📦 Additional Programs You'll Need

If you are not familiar with these, I recommend you take some time to read through them before installing them.

- Widgets   
    - [Panel Colorizer](https://github.com/luisbocanegra/plasma-panel-colorizer)
    - [HTML Clock](https://store.kde.org/p/1473016)
    - [Kurve](https://store.kde.org/p/2299506)
    - [CAVA](https://github.com/karlstav/cava)
    - [Material You Colors](https://github.com/luisbocanegra/kde-material-you-colors)
    - [PlasMusic Toolbar](https://store.kde.org/p/2088872)
- Others
    - [oh-my-zsh](https://ohmyz.sh/)
    - [YAMIS Icon Pack](https://store.kde.org/p/2303161)
    - [Hackneyed](https://store.kde.org/p/999998)

## 🔨 Setup
After all the prerequisites are installed, let's start setting up the system. 

### Material You Colors
<img src="material-you-colors-config.png">
Insert the following color: #446f4c

### Konsole
```
mkdir -p ~/.local/share/konsole && cp -r kuroki/konsole/Kuroki.colorscheme ~/.local/share/konsole/.
```

### oh-my-zsh theme
```
cp -r kuroki/oh-my-zsh/kuroki.zsh-theme ~/.oh-my-zsh/themes/.
```
Enable it in your .zshrc:
```
ZSH_THEME="kuroki"
```

### Panel setups
Now it's time for the panels.

Unfortunately for us, KDE and most of it's plugins lack a straightforward way of saving panel setups. The online options are simply too finicky, and I don't like them, so let's use some elbow grease.
#### Panel Colorizer
To configure each panel:
- Run the commands in the codeblocks for their respective positions (always from dotfiles root)
- Add the panel to their respective side of the screen (top, left, right, bottom)
- Add the Panel Colorizer widget to the panel, remember to right click the widget and set it to hidden. You can still see the panel by going into edit mode
- Go to presets, scroll down, and apply the correct preset according to the position of the panel
- Configure them according to the panel configuration screenshot at the root of each panel's folder

Obs.: Left clicking the widget disables Panel Colorizer, left click it again to re-enable it.

#### Top-left panel setup
<img src="panels/top-left/top-left-preview.png">

```
mkdir -p ~/.config/panel-colorizer/presets && cp -r kuroki/panels/top-left/panel-colorizer-preset/Top-Left ~/.config/panel-colorizer/presets/
```
 - PlasMusic Toolbar, configured as per screenshots saved in plasmusic-toolbar-panel-configs
 - Kurve, configured as per screenshots saved in kurve-panel-configs

#### Top-middle panel setup
<img src="panels/top-middle/top-middle-preview.png">

```
mkdir -p ~/.config/panel-colorizer/presets && cp -r kuroki/panels/top-middle/panel-colorizer-preset/Top-Middle ~/.config/panel-colorizer/presets/
```
 - HTML Clock, one layout configured as per html-clock-preset

#### Top-right panel setup
<img src="panels/top-right/top-right-preview.png">

```
mkdir -p ~/.config/panel-colorizer/presets && cp -r kuroki/panels/top-right/panel-colorizer-preset/Top-Right ~/.config/panel-colorizer/presets/
```
- System tray, the layout for this one is very subjective, I'll leave it up to you
- Keyboard layout, I chose flag, you can choose whatever

#### Bottom panel setup
<img src="panels/bottom/bottom-preview.png">

```
mkdir -p ~/.config/panel-colorizer/presets && cp -r kuroki/panels/bottom/panel-colorizer-preset/bottom ~/.config/panel-colorizer/presets/
```
- Icons only task manager, no special configs applied

#### Left-floating panel setup
<img src="panels/left-floating/left-floating-preview.png">

```
mkdir -p ~/.config/panel-colorizer/presets && cp -r kuroki/panels/left-floating/panel-colorizer-preset/left-floating ~/.config/panel-colorizer/presets/
```
- Application launcher, replaced original KDE logo with OpenSUSE logo


### Widget setups
You'll need to do some eyeballing alongside our previously applied elbow grease to setup the widgets.
Follow the layout here:
<img src="widgets/layout.png">
- 7 System monitor widgets, you can change the values to whatever you feel more comfortable tracking
- PlasMusic Toolbar, configured as per screenshots saved in plasmusic-toolbar-full-view-configs
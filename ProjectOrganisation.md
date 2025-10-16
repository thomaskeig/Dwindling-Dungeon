# Project Organisation

## File Managament

In godot all file management actions (moving, renaming etc.) should be done within the editor because it will responsibly change any relevant referencing for you. This can get complicated when multiple people are working within their own branches so it is best to use more subfolders than you think you'll need to avoid having to refactor. In the rare case that refactoring is needed it is best to merge all branches to dev, make the refactoring chages and merge dev back to the branches.

folders should be named in snake case like_this_folder

### Addons Folder

This folder will contain any Addons (plugins) That are being used for development

### Assets Folder

This folder will hold all raw assets of any file type that are needed for the project (images, audio, models).

please seperate by asset type. like:

- assets/
  - images/
  - audio/
    - music/
    - sound_effects/

### Scenes Folder

This folder will contain all scenes made in the editor. These will be node based heirarchy trees. Scenes in godot represent both prefabs and "scenes" so a reusable player character will be a scene and a single use individual level will also be a scene as well as all UI.

scenes should be named in pascal case like MyScene.gd

### Scripts Folder

This folder will contain GDScript code that controlls the flow of the project. most scenes will need a script attached and these should be stores seperately.

scripts should be in pascal case like MyScript.gd

# RT-Texture2DArrayCreator

Ever wanted to make a Texture2DArray in Godot? Well this tool solves that. Why might you want to use a Texture2DArray? You can use it for Sampler2DArrays, which means if you pass in an instance shader uniform for an ID, you can then get a texture at that ID in the Sampler2DArray, which is particularly useful if you have a shader for many characters and have a lot of shared textures for armour.

You can alternatively use import settings for creating Texture2DArrays, however this slices up your texture into a Texture2DArray, which means you will need a very big texture that can often become a big unmanageable in graphics editors, and if they are done in a modelling software by painting, you may often get your painting bleeding over the UVs. Plus, you will still have to do a lot of manual work composing an atlas for this.

## Usage

This provides you with a new node called Texture2DArrayGenerator. This has 3 parameters exposed:
- Textures: An Array of Texture. These are the textures that populate your Texture2DArray. These must all share the same height and width.
- Export Path: A path to where you want to export this file to. You should be exporting to some kind of res:// style path.
- The filename: I recommend the filename component being .res so it is in a binary format. 

Once you have filled these in, you can then click the Make texture 2D Array button, and use your newly generated Texture2DArray wherever you need!

As a minor note, this is technically marked as a Plugin and will show up in your Plugins list. Enabling and disabling this plugin has no effect.

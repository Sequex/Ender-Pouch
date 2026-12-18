# Ender-Pouch
Adds the Ender Pouch item—a bundle that stores items in a pocket dimension, retrievable from your Ender Chest.

Based on original implementation by PearUhDox for [Cartographer](https://github.com/pearuhdox/Cartographer-2.0)

Functionality
---
Ender Pouches can be crafted using a Bundle and an Eye of Ender. Any item placed inside is stored in a pocket dimension.<br>
Hitting an Ender Chest with the bundle releases one item stack from your pocket dimension. Sneaking while hitting will release all items stored inside.

Ender Pouches can't be put inside other Ender Pouches.

Resource Pack
---
Ender Pouches come with an *optional* Resource Pack. This comes with a custom item texture, blank sound events for subtitles, and lang files for translation.<br>
It is not required, but is recommended to have.

Technical
---
<a href="https://modrinth.com/mod/unjank">
  <img
    src="https://github.com/Smithed-MC/unjank/blob/main/assets/badge.png?raw=true"
    style="image-rendering: pixelated; height: 22px"
  />
</a>
<a href="https://docs.smithed.dev/conventions">
  <img
    src="https://github.com/Smithed-MC/Docs/blob/main/badge.png?raw=true"
    style="image-rendering: pixelated; height: 22px"
  />
</a><br>

You can open the config menu via your pause screen menu or the command ``function ender_pouch:config``.<br>
Ender Pouches can be manually given via ``/loot give @s loot ender_pouch:ender_pouch``.

You can set a maximum capacity for Ender Pouch storage via score ``#gamerule.max_capacity ender_pouch.var``. (Default: 25)<br>
Setting it to 0 or less will allow for infinite storage. Changing this score does not affect existing Ender Pouch inventories.

``/function ender_pouch:debug`` shows the current version for Minecraft and the Ender Pouches datapack.<br>
Items with custom_data ``ender_pouch:{block:1b}`` won't be able to be stored by the Ender Pouch.<br>
Versioning uses context_int_provider tags ``#ender_pouch:(major/minor/patch)``, and predicate tag ``#ender_pouch:installed`` for install checking.

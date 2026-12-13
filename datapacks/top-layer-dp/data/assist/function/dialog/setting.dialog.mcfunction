#> assist:dialog/setting.dialog

$dialog show @s {\
  "type": "minecraft:multi_action",\
  "title": {\
    "translate": "assist.text.setting",\
    "fallback": "Map Options"\
  },\
  "body": {\
    "type": "minecraft:item",\
    "item": {\
      "id": "minecraft:flower_banner_pattern"\
    },\
    "show_decorations": false,\
    "show_tooltip": false\
  },\
  "actions": [\
    {\
      "label": {\
        "translate": "options.generic_value",\
        "with": [\
          {\
            "translate": "options.difficulty"\
          },\
          $(difficulty),\
        ]\
      },\
      "tooltip": $(difficulty_tooltip),\
      "action": {\
        "type": "minecraft:run_command",\
        "command": "/trigger assist.dialog.trigger set 11"\
      }\
    },\
    {\
      "label": {\
        "translate": "options.generic_value",\
        "with": [\
          {\
            "translate": "assist.text.setting.keep_inventory"\
          },\
          $(keep_inventory)\
        ]\
      },\
      "action": {\
        "type": "minecraft:run_command",\
        "command": "/trigger assist.dialog.trigger set 12"\
      }\
    },\
    {\
      "label": {\
        "translate": "options.generic_value",\
        "with": [\
          {\
            "translate": "gamerule.minecraft.natural_health_regeneration"\
          },\
          $(natural_health_regeneration)\
        ]\
      },\
      "action": {\
        "type": "minecraft:run_command",\
        "command": "/trigger assist.dialog.trigger set 13"\
      }\
    },\
    {\
      "label": {\
        "translate": "options.generic_value",\
        "with": [\
          {\
            "translate": "gamerule.minecraft.immediate_respawn"\
          },\
          $(immediate_respawn)\
        ]\
      },\
      "action": {\
        "type": "minecraft:run_command",\
        "command": "/trigger assist.dialog.trigger set 14"\
      }\
    },\
    {\
      "label": {\
        "translate": "options.generic_value",\
        "with": [\
          {\
            "translate": "gamerule.minecraft.pvp"\
          },\
          $(pvp)\
        ]\
      },\
      "tooltip": {\
        "translate": "gamerule.minecraft.pvp.description"\
      },\
      "action": {\
        "type": "minecraft:run_command",\
        "command": "/trigger assist.dialog.trigger set 15"\
      }\
    },\
    {\
      "label": {\
        "translate": "options.generic_value",\
        "with": [\
          {\
            "translate": "assist.text.setting.locator_bar"\
          },\
          $(locator_bar)\
        ]\
      },\
      "tooltip": {\
        "translate": "gamerule.minecraft.locator_bar.description"\
      },\
      "action": {\
        "type": "minecraft:run_command",\
        "command": "/trigger assist.dialog.trigger set 16"\
      }\
    },\
    {\
      "label": {\
        "translate": "assist.text.thing",\
        "fallback": ":(",\
        "with": [\
          {\
            "translate": "options.generic_value",\
            "with": [\
              {\
                "translate": "assist.text.setting.deaths"\
              },\
              $(deaths)\
            ]\
          }\
        ]\
      },\
      "tooltip": {\
        "translate": "assist.text.thing",\
        "fallback": ":(",\
        "with": [\
          {\
            "translate": "assist.text.setting.deaths.desc"\
          }\
        ]\
      },\
      "action": {\
        "type": "minecraft:run_command",\
        "command": "/trigger assist.dialog.trigger set 17"\
      }\
    },\
    {\
      "label": {\
        "translate": "assist.text.thing",\
        "fallback": ":(",\
        "with": [\
          {\
            "translate": "options.generic_value",\
            "with": [\
              {\
                "translate": "assist.text.setting.health"\
              },\
              $(health)\
            ]\
          }\
        ]\
      },\
      "tooltip": {\
        "translate": "assist.text.thing",\
        "fallback": ":(",\
        "with": [\
          {\
            "translate": "assist.text.setting.health.desc"\
          }\
        ]\
      },\
      "action": {\
        "type": "minecraft:run_command",\
        "command": "/trigger assist.dialog.trigger set 18"\
      }\
    },\
    {\
      "label": {\
        "translate": "gui.done"\
      },\
      "action": {\
        "type": "minecraft:run_command",\
        "command": "/trigger assist.dialog.trigger set 10"\
      }\
    }\
  ],\
  "exit_action": {\
    "label": {\
      "translate": "gui.cancel"\
    },\
    "action": {\
      "type": "minecraft:show_dialog",\
      "dialog": "assist:main"\
    }\
  },\
  "after_action": "none",\
  "pause": false\
}

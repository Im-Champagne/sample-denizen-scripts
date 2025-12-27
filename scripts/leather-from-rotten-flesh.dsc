# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #
# | The Concept: "The Eco-Chic Tanner"                              | #
# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #
# | Description: Let's be honest, Rotten Flesh is just gross and    | #
# | usually ends up cluttering chests. This script recycles that    | #
# | waste into something usable, making sure nothing goes to waste  | #
# | in your world! It's automagical recycling!                      | #
# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #
# v                                                                 v #
# -                     *       ..     .-.   *                      - #
# -                         .  ..   .:.                      ˚      - #
# -         *             ..  ..=. . .  *        *                  - #
# -                     ...:  ....-..:..:.           +              - #
# -  ˚              o     .: . .==  ..       o             ˚        - #
# -          x          .=-+=: .  :. :. .:                          - #
# -                    .+-+:-.-*:..=*:   .-                         - #
# -                   :-*= -:.-:-*-: .:              *              - #
# -      ˚           +:*:::+.. .:.-.   .       '                    - #
# -                 +*#=+-+===*--+.                    .            - #
# #               .**#+.:.:-+:.+-     ‧₊˚✧ Made By  ₊‧✩             - #
# #              :+=*.-....--:+=.    ✩‧₊˚Champagne 🥂.₊✩*'         - #
# -              +=%.:..-...:*-    ˚                                - #
# #             -=*:.::.:+:-+:          12 / 27 / 25                - #
# #             +--....::.=*.    '      Version 1.00                - #
# -             .*=:--::===.                             o          - #
# -              *===++==.                                          - #
# -       ˚     +:==:.                                              - #
# -            .=:=.                         ˚                      - #
# -            ==-                                                  - #
# -          .+--         o                                         - #
# -         .=*.                                      x             - #
# -        :+=.                                                     - #
# -       -:#.                                                      - #
# -   -=-===+-*.                       +                            - #
# - .=*+..+.                                                        - #
# ^                                                                 ^ #
# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #
# | Idea: Adds a custom furnace recipe that allows players to cook  | #
# | Rotten Flesh into Leather.                                      | #
# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #
# | Result: A renewable, peaceful source of leather that gives a    | #
# | proper use to zombie drops without needing to farm cows!        | #
# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #

leather_from_rotten_flesh:
  type: item
  material: leather
  # This is super important! Setting this to true means the result is
  # treated as plain vanilla Leather, so it will stack automagically
  # with normal leather you find. Without this, it would be a unique
  # "Script Item" and wouldn't want to stack with others!
  no_id: true
  recipes:
    1:
      type: furnace
      input: rotten_flesh
      # Optional: Experience gained (Vanilla standard is 0.35)
      experience: 0.35
      # Optional: Time to cook (Vanilla standard is 10s)
      cook_time: 10s

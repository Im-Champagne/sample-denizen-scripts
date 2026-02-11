# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #
# | The Concept: "The Itchy-Scratchy Infestation"                   | #
# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #
# | Description: This script adds a little bit of realistic (and    | #
# | slightly fricken' creepy) consequence to tangling with          | #
# | silverfish. There's a chance to catch "bed bugs" which can      | #
# | then infect your sleeping spot! Oh no!                          | #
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
# #             -=*:.::.:+:-+:          10 / 02 / 26                - #
# #             +--....::.=*.    '      Version 1.0.0               - #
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
# | Idea: Silverfish bites have a 50% chance to give you the        | #
# | "bed bugs" flag. If you sleep while infested, you'll bork your  | #
# | bed, making it a hazard for you or anyone else!                 | #
# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #
# | Result: Adds a layer of survival challenge and makes those      | #
# | tiny pests much more threatening to your home stability!        | #
# x ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ x #
silverfish_handler:
  type: world
  debug: false
  events:
    # 50% chance to get bed bugs from silverfish damage
    # We don't want to bork the player's day too hard, but 50/50 feels fair!
    on player damaged by silverfish:
      - if <util.random_chance[50]>:
        - if !<player.has_flag[behr.bed_bugs]>:
          - narrate "<&6>[<&e>🪳<&6>] <&e>You feel a strange itch after that silverfish bite..."

        # Flag lasts for 36 hours of real time!
        - flag <player> behr.bed_bugs:<util.time_now> expire:36h

    on player enters bed flagged:behr.bed_bugs:
      # If the player is currently infected, they silently infect the bed!
      - if <player.has_flag[behr.bed_bugs]>:
        - flag <context.location> behr.infected_bed:<util.time_now> expire:72h
        - if !<context.location.has_flag[behr.infected_bed]>:
          - stop

      # If the bed is already infected, the player gets bed bugs (or refreshes them) and takes a little "nip"
      - if <context.location.has_flag[behr.infected_bed]>:
        - flag <player> behr.bed_bugs:<util.time_now> expire:36h
        - wait 1s
        # Play some "creepy crawly" effects so they know something is wrong!
        - repeat <util.random.int[3].to[9]>:
          - playeffect at:<player.location> effect:block_crumble special_data:[material=stone] quantity:5 offset:0.25
          - playeffect at:<player.location> effect:cloud quantity:5 offset:0.25
          - playsound <player> sound:entity.silverfish.ambient
          - animate <player> animation:hurt
          - wait 10t

    on player leaves bed flagged:behr.bed_bugs:
      - define location <context.location>

      # When you get out of an infected bed, sometimes the bugs come out to play!
      - if <[location].has_flag[behr.infected_bed]>:
        - repeat <util.random.int[0].to[5]>:
          - playeffect at:<[location].center> effect:dust special_data:[material=stone] quantity:5 offset:0.25
          - playeffect at:<[location].center> effect:cloud quantity:5 offset:0.25
          - playsound <player> sound:entity.silverfish.ambient

          # Attribute modifiers for scale - tiny silverfish for bed bugs!
          - define attributes <map[scale=<map[key=custom:scale;operation=MULTIPLY_SCALAR_1;AMOUNT=-0.5]>]>
          - spawn silverfish[max_health=10;health=1;attribute_modifiers=<[attributes]>] <context.location.center>

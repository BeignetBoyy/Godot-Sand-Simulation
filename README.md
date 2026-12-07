# Godot Sand Simulation

This is a a sand simulation experimentation I made in Godot. It's honestly not great and very janky but I just wanted to test it out.

It works by checking for each cell which of the 8 neighbouring cells are accessible and moving accordingly.
| 6 | 7 | 8 |
|---|---|---|
| 4 | X | 5 |
| 1 | 2 | 3 |

For the time being, there are 5 types of particules, they check the cells in the following order before moving there :
- Sand : 2, 3, 1
- Water : 2, 3, 1, 5, 4
- Rock : Doesn't move
- Weird water : 7, 8, 6, 5, 4 (Just reverse gravity water)
- Acid : 2, 3, 1, 7, 8, 6, 5, 4 (Spreads to any neighbouring cell that isn't Acid/Empty)

I think I might have changed Acid but haven't pushed the changes.

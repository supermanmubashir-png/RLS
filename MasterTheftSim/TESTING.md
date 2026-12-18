# Master Theft Sim — multiplayer test checklist

## Studio setup
- [ ] Copy ModuleScripts into `ServerScriptService/MTS/Modules`.
- [ ] Add the bootstrap Script into `ServerScriptService/MTS`.
- [ ] Add the client LocalScript into `StarterPlayer/StarterPlayerScripts`.
- [ ] Run once in Play mode and inspect Output for module errors.

## Multiplayer
- [ ] Use Test > Start with 2 clients.
- [ ] Confirm both clients spawn in the same server city.
- [ ] Create a crew from client A.
- [ ] Join the crew from client B using a later crew-invite UI milestone (currently only Create/Leave and server join action plumbing).
- [ ] Spawn a garage car and verify the other client can see it.
- [ ] Start courier activity on both clients and complete checkpoints independently.
- [ ] Confirm each reward is server-awarded only once per run.
- [ ] Test leaving while owning a vehicle.

## Persistence
- [ ] Publish a private test experience.
- [ ] Enable Studio Access to API Services on the test copy only.
- [ ] Join, earn cash, buy a property, leave and rejoin.
- [ ] Confirm profile values restore.
- [ ] Check Output for DataStore throttle or failure messages.

## Devices
- [ ] Test keyboard / mouse.
- [ ] Test touch controls with Device Emulator and a real phone.
- [ ] Test a controller.
- [ ] Check UI safe areas and ProximityPrompt interaction controls.

## Current known limitations
- Vehicle is an arcade prototype using body movers, not production suspension or tire physics.
- NPC traffic and pedestrian AI are not included in this commit; city geometry is a greybox.
- Property ownership is saved, but there is not yet a furnished private interior or a property management screen.
- Crew creation and leave plumbing exist; a full invite/join UI and cross-server party system are planned.
- Courier activities are basic shared-world checkpoints, not a finished story campaign.
- This commit has not been executed in Roblox Studio, so test all scripts and fix runtime issues before publishing.

# Master Theft Sim — production roadmap

## Version 1.2.1 visual foundation\n- [x] Compact HUD spacing pass\n- [x] In-game visual-effect presets (Low through Extreme)\n- [x] Future lighting, atmosphere, bloom, sun rays and color grading\n- [x] Existing touch actions retained\n\n## Current milestone: Multiplayer city sandbox foundation
Implemented in this repository folder:
- [x] Server-generated four-district city greybox
- [x] Shared multiplayer session
- [x] Server-side player cash / level / stamina profile
- [x] Basic persistence wrapper
- [x] Personal garage vehicle prototype
- [x] Shared courier activity with per-player progress
- [x] Property purchase prototype
- [x] Four-player crew grouping and world pings
- [x] HUD, touch actions, controller input hooks
- [x] Free-to-play project setup

## City expansion and visual-quality milestone\n- [x] Add a procedural facade detail pass: window bays, metal sills, floor bands, corner trims, entrance awnings and rooftop equipment.\n- [x] Add Downtown Financial Tower and Meridian Hotel landmarks.\n- [x] Add Central Park fountain and planted green space.\n- [x] Add crosswalk stripes and parking-bay markings.\n- [x] Add four-gate City Circuit time trial with server-validated progress and reward.\n- [ ] Replace procedural blockout landmarks with detailed original meshes and PBR materials.\n\n## Story milestone — Chapter 1 foundation\n- [x] Add Jack’s original opening chapter, “Jack’s First Day.”\n- [x] Add three server-validated story check-ins.\n- [x] Add chapter objective text to the compact HUD and phone entry.\n- [x] Award the chapter completion reward on the server.\n- [ ] Add dialogue scenes, character animation, branching choices and later chapters.\n\n## Milestone 2 — city quality
- [ ] Replace greybox buildings with original modular architecture kits. **Required for the actual FRONTLINES-level visual target; lighting alone is not enough.**
- [ ] Create unique, furnished interiors for apartments, shops, offices and public spaces.
- [ ] Add district landmarks, parks, transit hubs and waterfront.
- [ ] Add road markings, signs, traffic lights and better sidewalks.
- [ ] Add original sky, weather presets, material variants and ambient audio.
- [ ] Add pedestrian animation sets, schedules and safe interactions.

## Milestone 3 — vehicles and transport
- [ ] Proper suspension and wheel constraints for each vehicle class.
- [ ] Cars, motorcycles, bicycles, buses and boats using original designs.
- [ ] Vehicle customization, paint, wheels, garages and saved ownership.
- [ ] Fuel / charging as an optional gameplay loop.
- [ ] Traffic lanes, junction logic, traffic lights and pedestrian crossings.
- [ ] Mobile steering wheel / buttons and full controller tuning.

## Milestone 4 — life, jobs and economy
- [ ] More jobs: courier, taxi, public transport, repair, delivery and photography.
- [ ] Stores, restaurants, clothing shops and service interiors.
- [ ] Property interiors, furniture placement and player storage.
- [ ] Business ownership and passive, balanced income.
- [ ] Inventory, collectibles, achievements and daily activities.
- [ ] Balanced economy that never requires real-money purchases.

## Milestone 5 — story and world simulation
- [ ] Original chapter-based story and optional side missions.
- [ ] Mission cutscenes and dialogue system.
- [ ] NPC relationships, schedules and reputation.
- [ ] Dynamic day / night and weather transitions.
- [ ] Radio stations with original or properly licensed music.
- [ ] City events, races, exploration challenges and social activities.

## Milestone 6 — multiplayer production
- [ ] Party invitations and cross-server party travel.
- [ ] Co-op mission state and reward balancing.
- [ ] Friend-safe public / private session options.
- [ ] Server-side validation for every reward and inventory change.
- [ ] Rate limits, exploit monitoring, moderation and report flows.
- [ ] Save conflict handling, retry queue and data migration.
- [ ] Load testing at intended server size.

## Milestone 7 — release quality
- [ ] Full mobile / PC / controller UI review.
- [ ] Accessibility: readable UI, remappable controls and reduced-motion option.
- [ ] Performance budget per district and streaming validation.
- [ ] Localization and platform compliance.
- [ ] Closed playtests, bug triage and public beta.
- [ ] Publish as a **free-to-play** Roblox experience.

## Quality target

The target is an original, polished open-world sandbox with a comparable *breadth of systems* to classic large open-world games over time. It is not realistic to promise GTA IV/VI fidelity, map scale, story length or production quality from a single code generation. Art, animation, sound, content and QA are major parts of that work.
\n\n## FRONTLINES visual target\nThe goal is to approach Roblox FRONTLINES' visual quality as closely as Roblox and target devices permit. Version 1.2.1 adds lighting and post-processing foundations only. High-detail custom meshes, PBR texture sets, foliage, character and vehicle art, animation, interiors and device profiling remain required. Exact visual parity is not claimed.\n
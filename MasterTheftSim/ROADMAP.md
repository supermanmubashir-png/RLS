# Master Theft Sim — production roadmap

## Version 1.2.1 visual foundation
- [x] Compact HUD spacing pass
- [x] In-game visual-effect presets (Low through Extreme)
- [x] Future lighting, atmosphere, bloom, sun rays and color grading
- [x] Existing touch actions retained

## Current milestone: Multiplayer city sandbox foundation
Implemented in this repository folder:
- [x] Server-generated four-district city greybox
- [x] Shared multiplayer session
- [x] Server-side player cash / level / stamina profile
- [x] Basic persistence wrapper
- [x] Six original vehicle classes with enterable driver seats
- [x] Garage showroom, server-validated vehicle purchases and saved ownership
- [x] Shared courier activity with per-player progress
- [x] Property purchase prototype
- [x] Four-player crew grouping and world pings
- [x] HUD, touch actions, controller input hooks
- [x] Functional Style Studio, Cafe and City Directory panels
- [x] Temporary GPS beacons for four existing districts
- [x] Three server-validated checkpoint activities with profile-based rewards
- [x] City Services job menu available from the phone and physical board
- [x] Auto Customs showroom vehicle purchase access
- [x] Five saved vehicle paint finishes with in-game cash cost
- [x] Free-to-play project setup

## City expansion and visual-quality milestone
- [x] Add a procedural facade detail pass: window bays, metal sills, floor bands, corner trims, entrance awnings and rooftop equipment.
- [x] Add Downtown Financial Tower and Meridian Hotel landmarks.
- [x] Add Central Park fountain and planted green space.
- [x] Add crosswalk stripes and parking-bay markings.
- [x] Add four-gate City Circuit time trial with server-validated progress and reward.
- [ ] Replace procedural blockout landmarks with detailed original meshes and PBR materials.

## Story milestone — Chapter 1 foundation
- [x] Add Jack’s original opening chapter, “Jack’s First Day.”
- [x] Add three server-validated story check-ins.
- [x] Add chapter objective text to the compact HUD and phone entry.
- [x] Award the chapter completion reward on the server.
- [ ] Add dialogue scenes, character animation, branching choices and later chapters.

## Milestone 2 — city quality
- [ ] Replace greybox buildings with original modular architecture kits. **Required for the actual FRONTLINES-level visual target; lighting alone is not enough.**
- [ ] Create unique, furnished interiors for apartments, shops, offices and public spaces.
- [ ] Add district landmarks, parks, transit hubs and waterfront.
- [ ] Add road markings, signs, traffic lights and better sidewalks.
- [ ] Add original sky, weather presets, material variants and ambient audio.
- [ ] Add pedestrian animation sets, schedules and safe interactions.

## Milestone 3 — vehicles and transport
- [ ] Proper suspension and wheel constraints for each vehicle class.
- [ ] Cars, motorcycles, bicycles, buses and boats using original designs.
- [x] Saved five-finish vehicle paint customization for the six starter classes.
- [ ] Wheel selection, performance upgrades, repairs and advanced garage storage.
- [ ] Fuel / charging as an optional gameplay loop.
- [ ] Traffic lanes, junction logic, traffic lights and pedestrian crossings.
- [ ] Mobile steering wheel / buttons and full controller tuning.

## Milestone 4 — life, jobs and economy
- [x] Add Park Photo Tour, Residential Parcel Run and Downtown Landmark Survey activities.
- [ ] More jobs: taxi, public transport, repair and expanded delivery.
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


## FRONTLINES visual target
The goal is to approach Roblox FRONTLINES' visual quality as closely as Roblox and target devices permit. Version 1.2.1 adds lighting and post-processing foundations only. High-detail custom meshes, PBR texture sets, foliage, character and vehicle art, animation, interiors and device profiling remain required. Exact visual parity is not claimed.


# Complete Open-World Game Master List — MTS production target

This is the requested content catalogue for an original open-world game. Counts below are planned targets, not assets or features already implemented.

## 1. Vehicles — 692 planned

### Cars — 350
- Supercars 30; hypercars 15; sports cars 35; muscle cars 20; classic cars 20.
- Luxury sedans 20; regular sedans 20; SUVs 30; off-road vehicles 20; pickup trucks 15.
- Coupes 15; hatchbacks 15; convertibles 15; electric cars 15; vans 15.
- Limousines 5; taxis 5; racing cars 15.

### Two-wheelers — 100
- Sport motorcycles 20; superbikes 15; cruisers 10; dirt bikes 10; touring motorcycles 10.
- Scooters 10; electric motorcycles 10; BMX bicycles 5; mountain bicycles 5; road bicycles 5.

### Commercial — 86
- Heavy trucks 15; cargo trucks 10; delivery vans 10; buses 10; school buses 3.
- Garbage trucks 5; tow trucks 5; cement mixers 3; construction vehicles 10.
- Agricultural tractors 5; trailers 10.

### Emergency — 37
- Police sedans 8; police SUVs 5; police motorcycles 4; police vans 3.
- Ambulances 4; fire engines 5; fire rescue vehicles 3; coast guard vehicles 3; rescue helicopters 2.

### Aircraft — 67
- Private jets 10; passenger aircraft 8; cargo aircraft 6; fighter aircraft 8.
- Propeller aircraft 10; seaplanes 5; helicopters 15; military helicopters 5.

### Water vehicles — 52
- Speedboats 10; luxury yachts 8; fishing boats 8; sailboats 5; jet skis 5.
- Submarines 3; cargo ships 5; ferries 4; rescue boats 4.

### Required vehicle functionality
- [x] Six generated classes: compact, sports car, SUV, van, pickup and motorcycle.
- [x] Owner-only entry prompts and driver-seat interaction for the generated classes.
- [x] Garage showroom, server-checked purchases and saved vehicle ownership.
- [ ] Advanced suspension, realistic wheel constraints, seat animations and per-class handling QA.
- [ ] Distinct original models, interiors, seats, dashboards, lights and animations.
- [x] Vehicle ownership, saving, garage showroom and selection for the six starter classes.
- [ ] Garage storage slots, dealerships across the map and saved customization.
- [ ] Customization, paint, upgrades, repair and balanced vehicle damage.
- [ ] NPC-driven traffic, road behavior and emergency fleets.
- [ ] Working aircraft and watercraft controls and handling.
- [ ] PC, mobile and controller input testing.

## 2. Characters — stated target 312 slots
- Main protagonists 2; supporting characters 20; family 15; friends 20.
- Police characters 20; criminal characters 30; business owners 20; shopkeepers 15.
- Medical staff 10; emergency workers 10; random pedestrians 100; special NPCs 30.
- Customizable lead character Jack; original cast, dialogue, expressions, animation and voice direction.
- NPC schedules, conversations, reactions, services and world routines.

## 3. World map — 15 regions
1. Downtown
2. Financial District
3. Luxury District
4. Residential District
5. Industrial District
6. Airport District
7. Harbour District
8. Beach City
9. Tourist Island
10. Countryside
11. Mountain Region
12. Forest Region
13. Desert Region
14. Agricultural Region
15. Small Coastal Town

## 4. Buildings and interiors — planned counts
- Houses 40; apartments 30; luxury mansions 15; hotels 15.
- Shopping malls 8; supermarkets 15; restaurants 30; cafes 15.
- Hospitals 8; police stations 10; fire stations 8; airports 3.
- Banks 10; offices 20; schools 10; universities 5.
- Factories 15; warehouses 15; garages 20; nightlife venues 15.
- Interior target: enterable, furnished and interactive locations, not empty shells.

## 5. Shops and services
Clothing stores, supermarkets, electronics, furniture, jewellery, dealerships, repair shops, customization shops, petrol stations, restaurants, fast-food outlets, coffee shops, barber shops, tattoo studios, pharmacies, hospitals, banks, hotels, gyms, cinemas, nightclubs, sporting goods stores and convenience stores.

## 6. Equipment categories
Pistols, shotguns, rifles, precision weapons, non-lethal equipment, melee equipment, protective equipment, medical supplies, communication devices and utility gadgets. Keep implementation fictional and game-focused.

## 7. Animals and wildlife
- Pets: dogs and cats.
- Farm: cows, pigs, sheep, goats and chickens.
- Forest: deer, bears, foxes and rabbits.
- Predators: wolves, mountain lions and crocodiles.
- Birds: eagles, hawks, pigeons and seagulls.
- Marine: dolphins, sharks, whales and turtles.
- Small wildlife: rats, squirrels, frogs and snakes.

## 8. Activities and gameplay
Driving, racing, off-road exploration, swimming, boating, flying, parachuting, golf, tennis, bowling, fishing, wildlife activities, cycling, gym activities, photography, shopping, property management, business management, taxi driving, delivery jobs, vehicle repair, story missions, side missions and random world events.

## 9. Core systems
Driving and vehicle upgrades; traffic signals and AI drivers; NPC routines and reactions; wanted levels, patrols and investigations; cash, banking and purchases; buying, renting and decorating properties; rain, fog and storms; day/night; character appearance and skills; GPS and navigation; story, side missions and activities; multiplayer and co-op.

## 10. Additional content targets
100+ original clothing designs; 50+ hairstyles; 30+ tattoos; 50+ vehicle modifications; 20+ weather variations; 30+ original radio stations or playlists; 100+ collectibles; 50+ random events; 50+ original side missions; multiple original story chapters.

## Production and visual quality gates
- [ ] Replace the procedural blockout with custom, high-detail original environment assets.
- [ ] Build all 15 regions with distinct architecture, landmarks, roads and natural environments.
- [ ] Deliver finished interiors and interactive shops/services.
- [ ] Build and tune the vehicle catalogue as usable gameplay content.
- [ ] Complete the original cast, animation, dialogue, missions and audio.
- [ ] Implement the listed world systems with server-side validation and persistence.
- [ ] Create original high-quality materials, lighting, foliage, effects and sound.
- [ ] Profile and test PC, mobile and controller performance.
- [ ] Complete multiplayer, exploit, save-data and regression testing before release.

## Visual identity and honest scope

GTA V is the broad visual and open-world ambition; Roblox FRONTLINES is a Roblox-specific visual reference. MTS must remain an original game with its own identity rather than copying GTA V's protected characters, map, missions, branding, vehicle designs, music or assets. Exact 1:1 GTA V fidelity cannot be guaranteed. A lighting preset or procedural Parts pass does not satisfy this target; custom art, animation, audio, content production and device testing are essential.

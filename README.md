# NPC Tuner Traffic System

A lightweight and optimized FiveM client-side system that gives ambient NPC traffic vehicles random tuner-style builds.

Instead of constantly scanning every vehicle in the world, this system uses the `entityCreated` event for much better performance and reliability.

---

# Features

* Event-driven vehicle tuning system
* Tunes only ambient NPC traffic vehicles
* Prevents player vehicles from being modified
* Vehicle class whitelist support
* Random tuner-style builds
* Performance upgrades
* Neon lights
* Xenon lights
* Tire smoke colors
* Random wheel types
* Random paint combinations
* Window tints
* Duplicate tuning protection
* Automatic cleanup system
* Lightweight and optimized

---

# Installation

## 1. Add Resource

Place the resource into your server resources folder.

Example:

```txt
resources/[local]/npc_tuner_traffic
```

---

## 2. Add to server.cfg

```cfg
ensure npc_tuner_traffic
```

---

# Configuration

You can modify the tuning chance inside the script:

```lua
local TUNE_CHANCE = 35
```

This means 35% of eligible NPC traffic vehicles will spawn tuned.

---

# Allowed Vehicle Classes

By default the script tunes:

* Muscle
* Sports Classics
* Sports
* Super

You can edit the whitelist:

```lua
local allowedClasses = {
    [4] = true,
    [5] = true,
    [6] = true,
    [7] = true,
}
```

---

# How It Works

The system listens for newly created entities.

When a vehicle spawns:

1. Checks if it is an ambient traffic vehicle
2. Checks vehicle class whitelist
3. Ensures the driver is an NPC
4. Applies random tuner modifications
5. Marks the vehicle as already tuned

This avoids scanning all world vehicles repeatedly.

---

# Optimization

This system is significantly more optimized than traditional vehicle pool scanning methods.

Benefits:

* Lower CPU usage
* Better scalability
* No continuous vehicle loops
* Safer filtering
* Better multiplayer compatibility

---

# Included Modifications

Depending on randomization, vehicles may receive:

* Engine upgrades
* Brake upgrades
* Suspension upgrades
* Transmission upgrades
* Turbo
* Xenon headlights
* Neon kits
* Tire smoke
* Random wheel types
* Random paint combinations
* Window tints
* Cosmetic modifications

---

# Notes

* Player vehicles are ignored
* Script-created vehicles are ignored
* Only ambient traffic vehicles are affected
* Tuning happens only once per vehicle

---

# Requirements

* FiveM
* OneSync recommended

---

# License

Free to use and modify.

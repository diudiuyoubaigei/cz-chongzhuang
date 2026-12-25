#!/usr/bin/env python3
"""Shared path configuration for the Kaetram extraction/verification tools.

Every path can be overridden through an environment variable so the scripts
keep working outside the machine they were developed on.

    WORK       scratch directory (default /tmp/opencode)
    KAETRAM    project root      (default: the parent of this _tools dir)
    GODOT      Godot 4.6.1 binary
    UPSTREAM   checkout of the old open-source Kaetram-Open repository
"""
import os

_HERE = os.path.dirname(os.path.abspath(__file__))

WORK = os.environ.get('WORK', '/tmp/opencode')
KAETRAM = os.environ.get('KAETRAM', os.path.dirname(_HERE))
GODOT = os.environ.get('GODOT', os.path.join(WORK, 'Godot_v4.6.1-stable_linux.x86_64'))
UPSTREAM = os.environ.get('UPSTREAM', os.path.join(WORK, 'kaetram_open'))

TR_OUT = os.path.join(WORK, 'tr_out')
SRC = os.path.join(KAETRAM, 'v3.3.3_src')
DATA = os.path.join(KAETRAM, 'v3.3.3', 'data')
FORK = os.path.join(KAETRAM, 'fork_base')
TRANSLATIONS = os.path.join(KAETRAM, 'translations')

NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']

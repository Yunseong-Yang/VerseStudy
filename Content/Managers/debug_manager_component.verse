# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }

# using. Debugs
using { Debugs }

# A Verse-authored component that can be added to entities
debug_manager_component<public> := class<final_super>(component):


    OnBeginSimulation<override>():void =
        (super:)OnBeginSimulation()

        for :
            Ent : Entity.FindDescendantEntitiesWithComponent(debug_draw_component)
            Cmp := Ent.GetComponent[debug_draw_component]
        do:
            Cmp.DrawShape()

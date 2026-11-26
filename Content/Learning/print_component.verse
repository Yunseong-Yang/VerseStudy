# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }

# 단순히 메시지를 프린트 하기 위한 컴포넌트
print_component<public> := class<final_super>(component):

    var Ancestors : []entity = array{}
    OnBeginSimulation<override>():void =
        (super:)OnBeginSimulation()

        set Ancestors = for(Anc : Entity.FindAncestorEntities(entity)) do Anc

        for :
            Anc : Ancestors
        do:
            if (Parent := Anc.GetParent[]):
                Print("Ancestor: " + ToDiagnostic(Anc) + "Parent : " + ToDiagnostic(Parent))
            else:
                Print("Ancestor: " + ToDiagnostic(Anc))
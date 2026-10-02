# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }

# 단순히 메시지를 프린트 하기 위한 컴포넌트
print_component<public> := class<final_super>(component):

    var Descendants : []entity = array{}
    var Ancestors : []entity = array{}
    ArrayOfInts :[]int = array{1, 2, 3, 4, 5}

    OnBeginSimulation<override>():void =
        (super:)OnBeginSimulation()

        <# Entity.FindDescendantEntities는 entity의 모든 자식을 찾음(자신 포함) #>
        for (Desc : Entity.FindDescendantEntities(entity)):
            set Descendants += array{Desc}
            Print("Descendant : " + ToDiagnostic(Desc))
        
        <# Entity.FindDescendantEntities는 entity의 모든 조상을 찾음(자신 미포함) #>
        for (Anc : Entity.FindAncestorEntities(entity)):
            set Ancestors += array{Anc}
            Print("Ancestor : " + ToDiagnostic(Anc))


        if (FirstEntity := Descendants[0]):
            Print("First Entity: " + ToDiagnostic(FirstEntity))

        
        for (Index -> Element : ArrayOfInts):
            Print("Index : {Index} , " + "Element: {Element}")

        



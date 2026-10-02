# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }

# 단순히 메시지를 프린트 하기 위한 컴포넌트
print_component<public> := class<final_super>(component):

    var Descendants : []entity = array{}
    var Ancestors : []entity = array{}

    OnBeginSimulation<override>():void =
        (super:)OnBeginSimulation()

        <#>
            ':' 다음에는 다음 문단이 개행이 되어야 함
            'do' 다음에는 다음 문단이 같은 라인에 작성되어야 함
        set Descendants = for (Desc : Entity.FindDescendantEntities(entity)) : 
            Desc        
        set Ancestors = for (Anc : Entity.FindAncestorEntities(entity)) do Anc

        <#>
            for문 안에서는 다음과 같이 정의됨
            ':'에서는 컨테이너에서 요소를 하나씩 꺼내서 Desc에 담는 역할
            (~안의 각 요소)
            ':='는 값 하나를 계산해서 상수로 정의
            (이 값으로 정의)

        for (Desc : Descendants, Parent := Desc.GetParent[]) :
            Print("Parent = " + ToDiagnostic(Parent))
        
        <# 시뮬레이션 엔티티는 부모가 없으므로 반복이 중지됨#>
        for (Anc : Ancestors, Parent := Anc.GetParent[]) do Print("Parent = " + ToDiagnostic(Parent))

        <#>
            for: block + do : block 형태
            for :
                Desc : Descendants
                Parent := Desc.GetParent[]
            do:
                Print("Parent = " + ToDiagnostic(Parent))
        

        <#>
            Range 반복 처리 및 점 표기법
        var IntArray:[]int = array{}
        set IntArray = for (I := 1..10) do I

        for(Element : IntArray). Print("Element: {Element}")
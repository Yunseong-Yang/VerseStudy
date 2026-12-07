# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }

# 단순히 메시지를 프린트 하기 위한 컴포넌트
print_component<public> := class<final_super>(component):

    # Optional은 값이 "있을 수도 있고 없을 수도 있는" 타입. 타입 앞에 '?'을 붙임
    # int -> 정수가 반드시 있음
    # ?int -> 정수가 있거나 비어있음
    
    # 초기화는 var MaybeScore : ?int = false 처럼 할 수 있음
    # Optional 형변환은 'option'키워드 사용 ex) option{100}

    # Optional은 값이 아니므로 뒤에 '?'를 붙여서 값으로 빼줘야 함 ex) int?

    var Parents : []?entity = array{}

    OnBeginSimulation<override>():void =
        (super:)OnBeginSimulation()

        <# 
        set Parents = for (Ancestor : Entity.FindAncestorEntities(entity)):
            option{Ancestor.GetParent[]}
        #>
        for (Ancestor : Entity.FindAncestorEntities(entity)):
            set Parents += array{option{Ancestor.GetParent[]}}

        
        for (Parent : Parents):
            if (Parent?):
                Print("Has Parent")
            else:
                Print("No Parent")

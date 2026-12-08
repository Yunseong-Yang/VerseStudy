# Copyright Epic Games, Inc. All Rights Reserved.

using { /Verse.org }
using { /Verse.org/Native }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }

# 단순히 메시지를 프린트 하기 위한 컴포넌트
print_component<public> := class<final_super>(component):

    # tuple: 다양한 자료형을 저장하는 컨테이너 역할

    OnBeginSimulation<override>():void =
        (super:)OnBeginSimulation()

        
        AncestorsAndParent : []tuple(entity, ?entity) = for (Ancestor : Entity.FindAncestorEntities(entity)):
            MaybeParent : ?entity = option{Ancestor.GetParent[]}
            (Ancestor, MaybeParent)

        # 변수로 정의해서 1개씩 넣을 때,
        # var AncestorsAndParent : []tuple(entity, ?entity) = array{}

        # for (Ancestor : Entity.FindAncestorEntities(entity)):
        #     MaybeParent : ?entity = option{Ancestor.GetParent[]}
        #     set AncestorsAndParent += array{(Ancestor, MaybeParent)}
        
        for (Pair : AncestorsAndParent):
            if (Parent := Pair(1)?):
                Print("Ancestor: " + ToDiagnostic(Pair(0)) + "Parent: " + ToDiagnostic(Parent))
            else:
                Print("Ancestor: " + ToDiagnostic(Pair(0)))


        # 소괄호 대신 of 키워드를 활용할 수도 있음
        # for (Pair : AncestorsAndParent):
        #     if (Parent := (Pair of 1)?):
        #         Print of "Ancestor : " + ToDiagnostic(Pair of 0) + "Parent: " + ToDiagnostic(Parent)
        #     else:
        #         # ToDiagnostic of Pair of 0 -> 컴파일 에러
        #         Print of "Ancestor : " + ToDiagnostic of (Pair(0))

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

        # Map은 아래와 같이 선언
        var AncestorMaps : [entity]?entity = map{}

        # for(Anc : Entity.FindAncestorEntities(entity), set AncestorMaps[Anc] = option{Anc.GetParent[]}):
        for(Anc : Entity.FindAncestorEntities(entity)):
            # Map의 Key, Value 할당
            if(set AncestorMaps[Anc] = option{Anc.GetParent[]}):

        # Map의 Key, Value 추출
        for(Ent -> HasParent : AncestorMaps):
            # if (Parent is HasParent?), 문장 치환처럼 is(:=), at([]), of(())를 사용할 수 있지만 이는 선택적
            if (Parent := HasParent?) then Print("Ancestor Has Parent") else Print("Ancestor Has No Parent")


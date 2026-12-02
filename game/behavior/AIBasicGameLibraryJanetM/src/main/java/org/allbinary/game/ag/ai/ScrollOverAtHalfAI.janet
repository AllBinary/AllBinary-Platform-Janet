#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/game/ai/BasicAI :as BasicAI)
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))

# Java class ScrollOverAtHalfAI
(var jproto nil)
(var jnew_2 nil)
(var jm_processAI nil)

    
(set jnew_2 (fn jnew_2 [_ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "ScrollOverAtHalfAI" :jname "org.allbinary.game.ag.ai.ScrollOverAtHalfAI"} jproto))
        (JR/initReceiver this BasicAI/jproto BasicAI/jnew_2 _ownerLayerInterface _gameInput)
    this))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
        (var _ownerLayerInterface (JR/invoke this :jm_getOwnerLayerInterface))
        (var _x (JR/invoke _ownerLayerInterface :jm_getXP))
        (var _y (JR/invoke _ownerLayerInterface :jm_getYP))
        (var _halfWidth (JR/invoke _ownerLayerInterface :jm_getHalfWidth))
        (var _halfHeight (JR/invoke _ownerLayerInterface :jm_getHalfHeight))
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (if (> _x (JR/i32 (- (JR/invoke _displayInfo :jm_getLastWidth) _halfWidth)))
            (do
            (JR/invoke _ownerLayerInterface :jm_setPosition (JR/i32 (+ _halfWidth 1)) _y (JR/invoke _ownerLayerInterface :jm_getZP))))
        (if (> _y (JR/i32 (- (JR/invoke _displayInfo :jm_getLastHeight) _halfHeight)))
            (do
            (JR/invoke _ownerLayerInterface :jm_setPosition _x (JR/i32 (+ _halfHeight 1)) (JR/invoke _ownerLayerInterface :jm_getZP))))
        (if (< _x (JR/i32 (- _halfWidth)))
            (do
            (JR/invoke _ownerLayerInterface :jm_setPosition (JR/i32 (- (JR/invoke _displayInfo :jm_getLastWidth) _halfWidth)) _y (JR/invoke _ownerLayerInterface :jm_getZP))))
        (if (< _y (JR/i32 (- _halfHeight)))
            (do
            (JR/invoke _ownerLayerInterface :jm_setPosition _x (JR/i32 (- (JR/invoke _displayInfo :jm_getLastHeight) _halfHeight)) (JR/invoke _ownerLayerInterface :jm_getZP))))))

(set jproto (table/setproto @{:java-type "ScrollOverAtHalfAI" :java-interfaces [] :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI} BasicAI/jproto))



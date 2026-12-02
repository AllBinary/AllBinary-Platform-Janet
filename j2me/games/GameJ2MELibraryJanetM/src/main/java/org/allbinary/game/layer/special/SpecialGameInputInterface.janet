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
# package org.allbinary.game.layer.special

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../org/allbinary/graphics/paint/PaintableInterface :as PaintableInterface)

# Java class SpecialGameInputInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_up nil)
(var jm_down nil)
(var jm_right nil)
(var jm_left nil)
(var jm_strafeLeft nil)
(var jm_strafeRight nil)
(var jm_fire nil)
(var jm_special1 nil)
(var jm_special2 nil)
(var jm_special3 nil)
(var jm_special4 nil)
(var jm_special5 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "SpecialGameInputInterface" :jname "org.allbinary.game.layer.special.SpecialGameInputInterface"} jproto))
    this))

    
(set jm_up (fn jm_up [this]
    (error (JR/newException "AbstractMethodError" "up"))))
    
(set jm_down (fn jm_down [this]
    (error (JR/newException "AbstractMethodError" "down"))))
    
(set jm_right (fn jm_right [this]
    (error (JR/newException "AbstractMethodError" "right"))))
    
(set jm_left (fn jm_left [this]
    (error (JR/newException "AbstractMethodError" "left"))))
    
(set jm_strafeLeft (fn jm_strafeLeft [this]
    (error (JR/newException "AbstractMethodError" "strafeLeft"))))
    
(set jm_strafeRight (fn jm_strafeRight [this]
    (error (JR/newException "AbstractMethodError" "strafeRight"))))
    
(set jm_fire (fn jm_fire [this _layerManager _gameKeyEvent]
    (error (JR/newException "AbstractMethodError" "fire"))))
    
(set jm_special1 (fn jm_special1 [this _layerManager _gameKeyEvent]
    (error (JR/newException "AbstractMethodError" "special1"))))
    
(set jm_special2 (fn jm_special2 [this _layerManager _gameKeyEvent]
    (error (JR/newException "AbstractMethodError" "special2"))))
    
(set jm_special3 (fn jm_special3 [this _layerManager _gameKeyEvent]
    (error (JR/newException "AbstractMethodError" "special3"))))
    
(set jm_special4 (fn jm_special4 [this _layerManager _gameKeyEvent]
    (error (JR/newException "AbstractMethodError" "special4"))))
    
(set jm_special5 (fn jm_special5 [this _layerManager _gameKeyEvent]
    (error (JR/newException "AbstractMethodError" "special5"))))

(set jproto @{:java-type "SpecialGameInputInterface" :java-interfaces ["PaintableInterface" ] :jm_up jm_up :jm_up_0 jm_up :jm_down jm_down :jm_down_0 jm_down :jm_right jm_right :jm_right_0 jm_right :jm_left jm_left :jm_left_0 jm_left :jm_strafeLeft jm_strafeLeft :jm_strafeLeft_0 jm_strafeLeft :jm_strafeRight jm_strafeRight :jm_strafeRight_0 jm_strafeRight :jm_fire jm_fire :types_jm_fire_2 ["Any" "AllBinaryLayerManager" "GameKeyEvent" ]  :jm_fire_2 jm_fire :jm_special1 jm_special1 :types_jm_special1_2 ["Any" "AllBinaryLayerManager" "GameKeyEvent" ]  :jm_special1_2 jm_special1 :jm_special2 jm_special2 :types_jm_special2_2 ["Any" "AllBinaryLayerManager" "GameKeyEvent" ]  :jm_special2_2 jm_special2 :jm_special3 jm_special3 :types_jm_special3_2 ["Any" "AllBinaryLayerManager" "GameKeyEvent" ]  :jm_special3_2 jm_special3 :jm_special4 jm_special4 :types_jm_special4_2 ["Any" "AllBinaryLayerManager" "GameKeyEvent" ]  :jm_special4_2 jm_special4 :jm_special5 jm_special5 :types_jm_special5_2 ["Any" "AllBinaryLayerManager" "GameKeyEvent" ]  :jm_special5_2 jm_special5})



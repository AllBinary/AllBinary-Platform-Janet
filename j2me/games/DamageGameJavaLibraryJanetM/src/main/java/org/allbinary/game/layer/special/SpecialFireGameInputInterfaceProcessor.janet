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
(import ./SpecialGameInputInterfaceProcessor :as SpecialGameInputInterfaceProcessor)

# Java class SpecialFireGameInputInterfaceProcessor
(var jproto nil)
(var jnew_1 nil)
(var jm_processEvent nil)

    
(set jnew_1 (fn jnew_1 [_collidableDestroyableDamageableLayer]
    (var this (JR/constructorTable @{:jclass "SpecialFireGameInputInterfaceProcessor" :jname "org.allbinary.game.layer.special.SpecialFireGameInputInterfaceProcessor"} jproto))
        (JR/initReceiver this SpecialGameInputInterfaceProcessor/jproto SpecialGameInputInterfaceProcessor/jnew_1 _collidableDestroyableDamageableLayer)
    this))
    
(set jm_processEvent (fn jm_processEvent [this _allbinaryLayerManager _gameKeyEvent]
        (JR/invoke (this :f_specialGameInputInterface) :jm_fire _allbinaryLayerManager _gameKeyEvent)))

(set jproto (table/setproto @{:java-type "SpecialFireGameInputInterfaceProcessor" :java-interfaces [] :jm_processEvent jm_processEvent :types_jm_processEvent_2 ["Any" "AllBinaryLayerManager" "GameKeyEvent" ]  :jm_processEvent_2 jm_processEvent} SpecialGameInputInterfaceProcessor/jproto))



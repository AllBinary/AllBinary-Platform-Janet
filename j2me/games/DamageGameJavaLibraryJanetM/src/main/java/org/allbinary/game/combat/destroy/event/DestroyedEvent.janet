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
# package org.allbinary.game.combat.destroy.event

(import ../../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- NullGameCanvas/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/game/displayable/canvas/NullGameCanvas" "jm_getInstance" args))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(import ../../../../../../org/allbinary/logic/util/event/AllBinaryEventObject :as AllBinaryEventObject)
(defn- DestroyedEventHandler/jm_getInstance [& args] (JR/call jfile "./DestroyedEventHandler" "jm_getInstance" args))

# Java class DestroyedEvent
(var jproto nil)
(var jnew_1 nil)
(var jm_getAllBinaryGameCanvas nil)
(var jm_getLayerInterface nil)
(var jm_setAllBinaryGameCanvas nil)
(var jm_setLayerInterfaceForCircularStaticPool nil)
(var jm_toString nil)

    
(set jnew_1 (fn jnew_1 [_combatGameCanvas]
    (var this (JR/constructorTable @{:jclass "DestroyedEvent" :jname "org.allbinary.game.combat.destroy.event.DestroyedEvent" :f_allBinaryGameCanvas nil :f_allBinaryLayerInterface nil} jproto))
        (JR/initReceiver this AllBinaryEventObject/jproto AllBinaryEventObject/jnew_1 (DestroyedEventHandler/jm_getInstance))
    (put this :f_allBinaryGameCanvas (NullGameCanvas/jm_getInstance))
    (put this :f_allBinaryLayerInterface (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER))
        (JR/invoke this :jm_setAllBinaryGameCanvas _combatGameCanvas)
    this))
    
(set jm_getAllBinaryGameCanvas (fn jm_getAllBinaryGameCanvas [this]
        (this :f_allBinaryGameCanvas)))
    
(set jm_getLayerInterface (fn jm_getLayerInterface [this]
        (this :f_allBinaryLayerInterface)))
    
(set jm_setAllBinaryGameCanvas (fn jm_setAllBinaryGameCanvas [this _allBinaryGameCanvas]
        (set (this :f_allBinaryGameCanvas) _allBinaryGameCanvas)))
    
(set jm_setLayerInterfaceForCircularStaticPool (fn jm_setLayerInterfaceForCircularStaticPool [this _allBinaryLayerInterface]
        (set (this :f_allBinaryLayerInterface) _allBinaryLayerInterface)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append "DestroyedEvent: \n")
        (JR/invoke _stringBuffer :jm_append "AllBinaryLayerInterface: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke (this :f_allBinaryLayerInterface) :jm_toString))
        (JR/invoke _stringBuffer :jm_append "\nAllBinaryGameCanvas: ")
        (JR/invoke _stringBuffer :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString (JR/invoke this :jm_getAllBinaryGameCanvas)))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "DestroyedEvent" :java-interfaces [] :jm_getAllBinaryGameCanvas jm_getAllBinaryGameCanvas :jm_getAllBinaryGameCanvas_0 jm_getAllBinaryGameCanvas :jm_getLayerInterface jm_getLayerInterface :jm_getLayerInterface_0 jm_getLayerInterface :jm_setAllBinaryGameCanvas jm_setAllBinaryGameCanvas :types_jm_setAllBinaryGameCanvas_1 ["Any" "AllBinaryGameCanvas" ]  :jm_setAllBinaryGameCanvas_1 jm_setAllBinaryGameCanvas :jm_setLayerInterfaceForCircularStaticPool jm_setLayerInterfaceForCircularStaticPool :types_jm_setLayerInterfaceForCircularStaticPool_1 ["Any" "AllBinaryLayer" ]  :jm_setLayerInterfaceForCircularStaticPool_1 jm_setLayerInterfaceForCircularStaticPool :jm_toString jm_toString :jm_toString_0 jm_toString} AllBinaryEventObject/jproto))



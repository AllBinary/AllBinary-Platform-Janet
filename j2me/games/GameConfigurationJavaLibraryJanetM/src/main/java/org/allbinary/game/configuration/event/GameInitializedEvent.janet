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
# package org.allbinary.game.configuration.event

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ResourceLoadingLevelFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/resource/ResourceLoadingLevelFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/logic/util/event/AllBinaryEventObject :as AllBinaryEventObject)

# Java class GameInitializedEvent
(var jproto nil)
(var jnew_1 nil)
(var jm_setLevel nil)
(var jm_getLevel nil)
(var jm_setResourceLoadingLevel nil)
(var jm_getResourceLoadingLevel nil)

    
(set jnew_1 (fn jnew_1 [_anyType]
    (var this (JR/constructorTable @{:jclass "GameInitializedEvent" :jname "org.allbinary.game.configuration.event.GameInitializedEvent" :f_resourceLoadingLevel nil :f_level 0} jproto))
        (JR/initReceiver this AllBinaryEventObject/jproto AllBinaryEventObject/jnew_1 _anyType)
    (put this :f_resourceLoadingLevel ((ResourceLoadingLevelFactory/jm_getInstance) :f_LEVEL))
    
    this))
    
(set jm_setLevel (fn jm_setLevel [this _level]
        (set (this :f_level) _level)
        (set (this :f_resourceLoadingLevel) ((ResourceLoadingLevelFactory/jm_getInstance) :f_LEVEL))))
    
(set jm_getLevel (fn jm_getLevel [this]
        (this :f_level)))
    
(set jm_setResourceLoadingLevel (fn jm_setResourceLoadingLevel [this _resourceLoadingLevel]
        (set (this :f_resourceLoadingLevel) _resourceLoadingLevel)
        (set (this :f_level) (JR/invoke (this :f_resourceLoadingLevel) :jm_getLevel))))
    
(set jm_getResourceLoadingLevel (fn jm_getResourceLoadingLevel [this]
        (this :f_resourceLoadingLevel)))

(set jproto (table/setproto @{:java-type "GameInitializedEvent" :java-interfaces [] :jm_setLevel jm_setLevel :jm_setLevel_1 jm_setLevel :jm_getLevel jm_getLevel :jm_getLevel_0 jm_getLevel :jm_setResourceLoadingLevel jm_setResourceLoadingLevel :types_jm_setResourceLoadingLevel_1 ["Any" "ResourceLoadingLevel" ]  :jm_setResourceLoadingLevel_1 jm_setResourceLoadingLevel :jm_getResourceLoadingLevel jm_getResourceLoadingLevel :jm_getResourceLoadingLevel_0 jm_getResourceLoadingLevel} AllBinaryEventObject/jproto))



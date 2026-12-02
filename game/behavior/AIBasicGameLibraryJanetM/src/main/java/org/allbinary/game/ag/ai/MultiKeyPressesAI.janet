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
(defn- GameTickTimeDelayHelperFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/time/GameTickTimeDelayHelperFactory" "jm_getInstance" args))
(defn- TimeDelayHelper/jnew_1 [& args] (JR/call jfile "../../../../../org/allbinary/time/TimeDelayHelper" "jnew_1" args))
(import ../../../../../java/lang/Integer :as Integer)
(import ./KeyPressesAI :as KeyPressesAI)

# Java class MultiKeyPressesAI
(var jproto nil)
(var jnew_3 nil)
(var jm_processAI nil)
(var jm_update nil)
(var jm_toggle nil)
(var jm_disable nil)
(var jm_enable nil)

    
(set jnew_3 (fn jnew_3 [_hashtable _ownerLayerInterface _gameInput]
    (var this (JR/constructorTable @{:jclass "MultiKeyPressesAI" :jname "org.allbinary.game.ag.ai.MultiKeyPressesAI" :f_toggleTimeHelper nil :f_gameTickTimeDelayHelper nil} jproto))
        (JR/initReceiver this KeyPressesAI/jproto KeyPressesAI/jnew_3 _hashtable _ownerLayerInterface _gameInput)
    (put this :f_toggleTimeHelper (TimeDelayHelper/jnew_1 600))
    (put this :f_gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory/jm_getInstance))
        (JR/invoke this :jm_update)
    this))
    
(set jm_processAI (fn jm_processAI [this _allBinaryLayerManager]
    nil))
    
(set jm_update (fn jm_update [this]
        (var _gameInput (JR/invoke this :jm_getGameInput))
        (var _keys (this :f_keys))
        (var _size (length _keys))
        (if (JR/invoke this :jm_isOn)
            (do
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _key (JR/invoke (_keys _index) :jm_intValue))
                (if (not= _key (JR/i32 (- 1)))
                    (do
                    (JR/invoke _gameInput :jm_add (JR/invoke (this :f_gameKeyEventFactory) :jm_getInstanceForKey this _key)))))
                    (do (set _index (JR/i32 (+ _index 1)))))))
            (do
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _key (JR/invoke (_keys _index) :jm_intValue))
                (if (not= _key (JR/i32 (- 1)))
                    (do
                    (JR/invoke _gameInput :jm_addForRemoval (JR/invoke (this :f_gameKeyEventFactory) :jm_getInstanceForKey this _key)))))
                    (do (set _index (JR/i32 (+ _index 1))))))))))
    
(set jm_toggle (fn jm_toggle [this]
        (if (JR/invoke (this :f_toggleTimeHelper) :jm_isTime ((this :f_gameTickTimeDelayHelper) :f_startTime))
            (do
            (JR/invokeFrom KeyPressesAI/jproto this :jm_toggle)
            (JR/invoke this :jm_update)))))
    
(set jm_disable (fn jm_disable [this]
        (if (JR/invoke (this :f_toggleTimeHelper) :jm_isTime ((this :f_gameTickTimeDelayHelper) :f_startTime))
            (do
            (JR/invokeFrom KeyPressesAI/jproto this :jm_disable)
            (JR/invoke this :jm_update)))))
    
(set jm_enable (fn jm_enable [this]
        (if (JR/invoke (this :f_toggleTimeHelper) :jm_isTime ((this :f_gameTickTimeDelayHelper) :f_startTime))
            (do
            (JR/invokeFrom KeyPressesAI/jproto this :jm_enable)
            (JR/invoke this :jm_update)))))

(set jproto (table/setproto @{:java-type "MultiKeyPressesAI" :java-interfaces [] :jm_processAI jm_processAI :types_jm_processAI_1 ["Any" "AllBinaryLayerManager" ]  :jm_processAI_1 jm_processAI :jm_update jm_update :jm_update_0 jm_update :jm_toggle jm_toggle :jm_toggle_0 jm_toggle :jm_disable jm_disable :jm_disable_0 jm_disable :jm_enable jm_enable :jm_enable_0 jm_enable} KeyPressesAI/jproto))



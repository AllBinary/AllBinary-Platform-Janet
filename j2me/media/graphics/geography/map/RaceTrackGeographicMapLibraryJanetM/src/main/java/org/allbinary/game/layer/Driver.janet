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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- Aggression/jnew_3 [& args] (JR/call jfile "./Aggression" "jnew_3" args))

# Java class Driver
(var jproto nil)
(var jcell_NULL_DRIVER :jnone)
(var jstatic_NULL_DRIVER nil)
(var jsetstatic_NULL_DRIVER nil)
(var jnew_3 nil)
(var jm_getTurnSpeed nil)
(var jm_setTurnSpeed nil)
(var jm_getTrackPathSelectionSkill nil)
(var jm_setTrackPathSelectionSkill nil)
(var jm_getAggression nil)
(var jm_setAggression nil)

(set jstatic_NULL_DRIVER (fn jstatic_NULL_DRIVER []
  (when (= jcell_NULL_DRIVER :jnone) (set jcell_NULL_DRIVER (jnew_3 (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0) (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0) (Aggression/jnew_3 (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0) (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0) (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0)))))
  jcell_NULL_DRIVER))
(set jsetstatic_NULL_DRIVER (fn jsetstatic_NULL_DRIVER [value] (set jcell_NULL_DRIVER value)))

    
(set jnew_3 (fn jnew_3 [_turnSpeed _trackPathSelectionSkill _aggression]
    (var this (table/setproto @{:jclass "Driver" :f_turnSpeed nil :f_trackPathSelectionSkill nil :f_aggression nil} jproto))
    (put this :f_turnSpeed (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0))
    (put this :f_trackPathSelectionSkill (:jm_getAt (SmallIntegerSingletonFactory/jm_getInstance) 0))
    
        (:jm_setTurnSpeed this _turnSpeed)
        (:jm_setTrackPathSelectionSkill this _trackPathSelectionSkill)
        (set (this :f_aggression) _aggression)
    this))
    
(set jm_getTurnSpeed (fn jm_getTurnSpeed [this]
    (label jreturn
        (return jreturn (this :f_turnSpeed)))))
    
(set jm_setTurnSpeed (fn jm_setTurnSpeed [this _turnSpeed]
        (set (this :f_turnSpeed) _turnSpeed)))
    
(set jm_getTrackPathSelectionSkill (fn jm_getTrackPathSelectionSkill [this]
    (label jreturn
        (return jreturn (this :f_trackPathSelectionSkill)))))
    
(set jm_setTrackPathSelectionSkill (fn jm_setTrackPathSelectionSkill [this _trackPathSelectionSkill]
        (set (this :f_trackPathSelectionSkill) _trackPathSelectionSkill)))
    
(set jm_getAggression (fn jm_getAggression [this]
    (label jreturn
        (return jreturn (this :f_aggression)))))
    
(set jm_setAggression (fn jm_setAggression [this _aggression]
        (set (this :f_aggression) _aggression)))

(set jproto @{:jm_getTurnSpeed jm_getTurnSpeed :jm_setTurnSpeed jm_setTurnSpeed :jm_getTrackPathSelectionSkill jm_getTrackPathSelectionSkill :jm_setTrackPathSelectionSkill jm_setTrackPathSelectionSkill :jm_getAggression jm_getAggression :jm_setAggression jm_setAggression})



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
# package org.allbinary.game.physics.acceleration

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class BasicAccelerationProperties
(var jproto nil)
(var jnew_2 nil)
(var jm_setReverse nil)
(var jm_getReverse nil)
(var jm_setForward nil)
(var jm_getForward nil)

    
(set jnew_2 (fn jnew_2 [_forward _reverse]
    (var this (JR/constructorTable @{:jclass "BasicAccelerationProperties" :jname "org.allbinary.game.physics.acceleration.BasicAccelerationProperties" :f_forward 0 :f_reverse 0} jproto))
    
    
        (JR/invoke this :jm_setForward _forward)
        (JR/invoke this :jm_setReverse _reverse)
    this))
    
(set jm_setReverse (fn jm_setReverse [this _reverse]
        (set (this :f_reverse) _reverse)))
    
(set jm_getReverse (fn jm_getReverse [this]
        (this :f_reverse)))
    
(set jm_setForward (fn jm_setForward [this _forward]
        (set (this :f_forward) _forward)))
    
(set jm_getForward (fn jm_getForward [this]
        (this :f_forward)))

(set jproto @{:java-type "BasicAccelerationProperties" :java-interfaces [] :jm_setReverse jm_setReverse :jm_setReverse_1 jm_setReverse :jm_getReverse jm_getReverse :jm_getReverse_0 jm_getReverse :jm_setForward jm_setForward :jm_setForward_1 jm_setForward :jm_getForward jm_getForward :jm_getForward_0 jm_getForward})



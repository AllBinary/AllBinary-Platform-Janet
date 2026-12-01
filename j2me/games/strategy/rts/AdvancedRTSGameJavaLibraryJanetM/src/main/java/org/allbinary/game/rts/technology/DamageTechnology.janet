# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.rts.technology

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- UnitTechnologySingletonFactory/jm_getInstance [& args] (JR/call jfile "./UnitTechnologySingletonFactory" "jm_getInstance" args))

# Java class DamageTechnology
(var jproto nil)
(var jnew_1 nil)
(var jm_isCompleted nil)
(var jm_getPercentComplete nil)
(var jm_getLevel nil)
(var jm_getMaxLevel nil)
(var jm_getCost nil)
(var jm_downgrade nil)
(var jm_getDowngradeCost nil)
(var jm_isDowngradeable nil)
(var jm_getUpgradeCost nil)
(var jm_isUpgradeable nil)
(var jm_upgrade nil)
(var jm_isSelfUpgradeable nil)

    
(set jnew_1 (fn jnew_1 [_maxLevel]
    (var this (table/setproto @{:jclass "DamageTechnology" :f_level 0 :f_maxLevel 0} jproto))
    
    
        (set (this :f_maxLevel) _maxLevel)
    this))
    
(set jm_isCompleted (fn jm_isCompleted [this]
    (label jreturn
        (return jreturn false))))
    
(set jm_getPercentComplete (fn jm_getPercentComplete [this]
    (label jreturn
        (return jreturn 0))))
    
(set jm_getLevel (fn jm_getLevel [this]
    (label jreturn
        (return jreturn (this :f_level)))))
    
(set jm_getMaxLevel (fn jm_getMaxLevel [this]
    (label jreturn
        (return jreturn (this :f_maxLevel)))))
    
(set jm_getCost (fn jm_getCost [this]
    (label jreturn
        (return jreturn 0))))
    
(set jm_downgrade (fn jm_downgrade [this]
    nil))
    
(set jm_getDowngradeCost (fn jm_getDowngradeCost [this]
    (label jreturn
        (return jreturn 0))))
    
(set jm_isDowngradeable (fn jm_isDowngradeable [this]
    (label jreturn
        (return jreturn false))))
    
(set jm_getUpgradeCost (fn jm_getUpgradeCost [this]
    (label jreturn
        (return jreturn (JR/i32 (* (JR/i32 (* (:jm_getLevel this) (:jm_getLevel this))) 1000))))))
    
(set jm_isUpgradeable (fn jm_isUpgradeable [this]
    (label jreturn
        (if (< (:jm_getLevel this) (:jm_getMaxLevel this))
            (do
            (return jreturn true))
            (do
            (return jreturn false))))))
    
(set jm_upgrade (fn jm_upgrade [this]
        (set (this :f_level) (JR/i32 (+ (this :f_level) 1)))
        (var _unitTechnologySingletonFactory (UnitTechnologySingletonFactory/jm_getInstance))
        (:jm_setDamage _unitTechnologySingletonFactory (JR/i32 (+ (:jm_getDamage _unitTechnologySingletonFactory) (JR/i32 (* (:jm_getLevel this) 100)))))))
    
(set jm_isSelfUpgradeable (fn jm_isSelfUpgradeable [this]
    (label jreturn
        (return jreturn false))))

(set jproto @{:jm_isCompleted jm_isCompleted :jm_getPercentComplete jm_getPercentComplete :jm_getLevel jm_getLevel :jm_getMaxLevel jm_getMaxLevel :jm_getCost jm_getCost :jm_downgrade jm_downgrade :jm_getDowngradeCost jm_getDowngradeCost :jm_isDowngradeable jm_isDowngradeable :jm_getUpgradeCost jm_getUpgradeCost :jm_isUpgradeable jm_isUpgradeable :jm_upgrade jm_upgrade :jm_isSelfUpgradeable jm_isSelfUpgradeable})



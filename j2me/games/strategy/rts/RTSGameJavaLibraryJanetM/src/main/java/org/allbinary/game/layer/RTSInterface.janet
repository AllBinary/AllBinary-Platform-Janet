# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

# Java class RTSInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_isSelfUpgradeable nil)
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

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSInterface"} jproto))
    this))

    
(set jm_isSelfUpgradeable (fn jm_isSelfUpgradeable [this]
    (error (JR/newException "AbstractMethodError" "isSelfUpgradeable"))))
    
(set jm_isCompleted (fn jm_isCompleted [this]
    (error (JR/newException "AbstractMethodError" "isCompleted"))))
    
(set jm_getPercentComplete (fn jm_getPercentComplete [this]
    (error (JR/newException "AbstractMethodError" "getPercentComplete"))))
    
(set jm_getLevel (fn jm_getLevel [this]
    (error (JR/newException "AbstractMethodError" "getLevel"))))
    
(set jm_getMaxLevel (fn jm_getMaxLevel [this]
    (error (JR/newException "AbstractMethodError" "getMaxLevel"))))
    
(set jm_getCost (fn jm_getCost [this]
    (error (JR/newException "AbstractMethodError" "getCost"))))
    
(set jm_downgrade (fn jm_downgrade [this]
    (error (JR/newException "AbstractMethodError" "downgrade"))))
    
(set jm_getDowngradeCost (fn jm_getDowngradeCost [this]
    (error (JR/newException "AbstractMethodError" "getDowngradeCost"))))
    
(set jm_isDowngradeable (fn jm_isDowngradeable [this]
    (error (JR/newException "AbstractMethodError" "isDowngradeable"))))
    
(set jm_getUpgradeCost (fn jm_getUpgradeCost [this]
    (error (JR/newException "AbstractMethodError" "getUpgradeCost"))))
    
(set jm_isUpgradeable (fn jm_isUpgradeable [this]
    (error (JR/newException "AbstractMethodError" "isUpgradeable"))))
    
(set jm_upgrade (fn jm_upgrade [this]
    (error (JR/newException "AbstractMethodError" "upgrade"))))

(set jproto @{:jm_isSelfUpgradeable jm_isSelfUpgradeable :jm_isCompleted jm_isCompleted :jm_getPercentComplete jm_getPercentComplete :jm_getLevel jm_getLevel :jm_getMaxLevel jm_getMaxLevel :jm_getCost jm_getCost :jm_downgrade jm_downgrade :jm_getDowngradeCost jm_getDowngradeCost :jm_isDowngradeable jm_isDowngradeable :jm_getUpgradeCost jm_getUpgradeCost :jm_isUpgradeable jm_isUpgradeable :jm_upgrade jm_upgrade})



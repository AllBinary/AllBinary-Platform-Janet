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
# package org.allbinary.game.configuration

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../javax/microedition/lcdui/Gauge :as Gauge)

# Java class GameConfigurationGauge
(var jproto nil)
(var jnew_1 nil)

    
(set jnew_1 (fn jnew_1 [_gameConfiguration]
    (var this (JR/constructorTable @{:jclass "GameConfigurationGauge" :jname "org.allbinary.game.configuration.GameConfigurationGauge"} jproto))
        (JR/initReceiver this Gauge/jproto Gauge/jnew_4 (JR/invoke _gameConfiguration :jm_getName) (JR/invoke (JR/invoke _gameConfiguration :jm_isModifiable) :jm_booleanValue) (JR/i32 (- (JR/invoke (JR/invoke _gameConfiguration :jm_getMaxValue) :jm_intValue) (JR/invoke (JR/invoke _gameConfiguration :jm_getMinValue) :jm_intValue))) (JR/i32 (- (JR/invoke (JR/invoke _gameConfiguration :jm_getValue) :jm_intValue) (JR/invoke (JR/invoke _gameConfiguration :jm_getMinValue) :jm_intValue))))
    this))

(set jproto (table/setproto @{:java-type "GameConfigurationGauge" :java-interfaces [] } Gauge/jproto))



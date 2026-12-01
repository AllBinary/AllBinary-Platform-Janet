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
(import ../../../../org/allbinary/layer/LayerInterface :as LayerInterface)
(import ./VehiclePropertiesCompositeInterface :as VehiclePropertiesCompositeInterface)

# Java class VehicleLayerInterface
(var jproto nil)
(var jnew_0 nil)
(var jm_getGameKeyEventList nil)
(var jm_getSpeedBasicDecimal nil)
(var jm_isReadyForExplosion nil)
(var jm_getRotationAnimationInterface nil)
(var jm_setRotationAnimationInterface nil)
(var jm_isDestroyed nil)
(var jm_isFinish nil)
(var jm_getFinalPosition nil)
(var jm_handleFinish nil)
(var jm_getGeographicMapCellPositionTracking nil)
(var jm_getGeographicMapCellHistoryArray nil)
(var jm_setGeographicMapCellHistoryArray nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "VehicleLayerInterface"} jproto))
    this))

    
(set jm_getGameKeyEventList (fn jm_getGameKeyEventList [this]
    (error (JR/newException "AbstractMethodError" "getGameKeyEventList"))))
    
(set jm_getSpeedBasicDecimal (fn jm_getSpeedBasicDecimal [this]
    (error (JR/newException "AbstractMethodError" "getSpeedBasicDecimal"))))
    
(set jm_isReadyForExplosion (fn jm_isReadyForExplosion [this]
    (error (JR/newException "AbstractMethodError" "isReadyForExplosion"))))
    
(set jm_getRotationAnimationInterface (fn jm_getRotationAnimationInterface [this]
    (error (JR/newException "AbstractMethodError" "getRotationAnimationInterface"))))
    
(set jm_setRotationAnimationInterface (fn jm_setRotationAnimationInterface [this _animationInterface]
    (error (JR/newException "AbstractMethodError" "setRotationAnimationInterface"))))
    
(set jm_isDestroyed (fn jm_isDestroyed [this]
    (error (JR/newException "AbstractMethodError" "isDestroyed"))))
    
(set jm_isFinish (fn jm_isFinish [this]
    (error (JR/newException "AbstractMethodError" "isFinish"))))
    
(set jm_getFinalPosition (fn jm_getFinalPosition [this]
    (error (JR/newException "AbstractMethodError" "getFinalPosition"))))
    
(set jm_handleFinish (fn jm_handleFinish [this]
    (error (JR/newException "AbstractMethodError" "handleFinish"))))
    
(set jm_getGeographicMapCellPositionTracking (fn jm_getGeographicMapCellPositionTracking [this]
    (error (JR/newException "AbstractMethodError" "getGeographicMapCellPositionTracking"))))
    
(set jm_getGeographicMapCellHistoryArray (fn jm_getGeographicMapCellHistoryArray [this]
    (error (JR/newException "AbstractMethodError" "getGeographicMapCellHistoryArray"))))
    
(set jm_setGeographicMapCellHistoryArray (fn jm_setGeographicMapCellHistoryArray [this _geographicMapCellHistory]
    (error (JR/newException "AbstractMethodError" "setGeographicMapCellHistoryArray"))))

(set jproto @{:jm_getGameKeyEventList jm_getGameKeyEventList :jm_getSpeedBasicDecimal jm_getSpeedBasicDecimal :jm_isReadyForExplosion jm_isReadyForExplosion :jm_getRotationAnimationInterface jm_getRotationAnimationInterface :jm_setRotationAnimationInterface jm_setRotationAnimationInterface :jm_isDestroyed jm_isDestroyed :jm_isFinish jm_isFinish :jm_getFinalPosition jm_getFinalPosition :jm_handleFinish jm_handleFinish :jm_getGeographicMapCellPositionTracking jm_getGeographicMapCellPositionTracking :jm_getGeographicMapCellHistoryArray jm_getGeographicMapCellHistoryArray :jm_setGeographicMapCellHistoryArray jm_setGeographicMapCellHistoryArray})



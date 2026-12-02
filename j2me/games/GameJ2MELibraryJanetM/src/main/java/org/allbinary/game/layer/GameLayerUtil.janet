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
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))

# Java class GameLayerUtil
(var jproto nil)
(var jnew_0 nil)
(var jm_isOnScreen nil)
(var jm_isInside nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "GameLayerUtil" :jname "org.allbinary.game.layer.GameLayerUtil"} jproto))
    this))
    
(set jm_isOnScreen (fn jm_isOnScreen [_layer]
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (var _viewPosition (JR/invoke _layer :jm_getViewPosition))
        (jm_isInside (JR/invoke _viewPosition :jm_getX) (JR/invoke _viewPosition :jm_getY) (JR/invoke _viewPosition :jm_getX2) (JR/invoke _viewPosition :jm_getY2) 0 0 (JR/invoke _displayInfo :jm_getLastWidth) (JR/invoke _displayInfo :jm_getLastHeight))))
    
(set jm_isInside (fn jm_isInside [_rectX1 _rectY1 _rectX2 _rectY2 _rect2X1 _rect2Y1 _rect2X2 _rect2Y2]
        (if (and (and (and (> _rectX1 _rect2X1) (< _rectX2 _rect2X2)) (> _rectY1 _rect2Y1)) (< _rectY2 _rect2Y2))
            (do
            (break true))
            (do
            (break false)))))

(set jproto @{:java-type "GameLayerUtil" :java-interfaces [] })



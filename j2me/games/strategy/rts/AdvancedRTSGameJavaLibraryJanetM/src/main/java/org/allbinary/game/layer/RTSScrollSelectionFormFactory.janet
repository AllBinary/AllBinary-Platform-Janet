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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- PointFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/PointFactory" "jm_getInstance" args))
(defn- Rectangle/jnew_3 [& args] (JR/call jfile "../../../../org/allbinary/graphics/Rectangle" "jnew_3" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- FormTypeFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/form/FormTypeFactory" "jm_getInstance" args))
(defn- MultipleScrollSelectionHorizontalForm/jm_createForm [& args] (JR/call jfile "../../../../org/allbinary/graphics/form/MultipleScrollSelectionHorizontalForm" "jm_createForm" args))
(defn- CommonButtons/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/CommonButtons" "jm_getInstance" args))
(defn- TouchButtonLocationHelper/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/input/motion/button/TouchButtonLocationHelper" "jnew_0" args))

# Java class RTSScrollSelectionFormFactory
(var jproto nil)
(var jnew_0 nil)
(var jm_getInstance nil)

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "RTSScrollSelectionFormFactory"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance [_formLabel _items]
    (label jreturn
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (var _touchButtonLocationHelper (TouchButtonLocationHelper/jnew_0))
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (var _menuX (JR/i32 (+ ((CommonButtons/jm_getInstance) :f_STANDARD_BUTTON_SIZE) (:jm_getColumnsRemainderHalf _touchButtonLocationHelper))))
        (var _width (JR/i32 (- (:jm_getLastWidth _displayInfo) (JR/i32 (* _menuX 2)))))
        (var _menuRectangle (Rectangle/jnew_3 (:jm_createXY (PointFactory/jm_getInstance) _menuX 16) _width ((CommonButtons/jm_getInstance) :f_STANDARD_BUTTON_SIZE)))
        (return jreturn (MultipleScrollSelectionHorizontalForm/jm_createForm _formLabel _items _menuRectangle ((FormTypeFactory/jm_getInstance) :f_HORIZONTAL_FORM) 0 (_basicColorFactory :f_BLACK) (_basicColorFactory :f_WHITE))))))

(set jproto @{})



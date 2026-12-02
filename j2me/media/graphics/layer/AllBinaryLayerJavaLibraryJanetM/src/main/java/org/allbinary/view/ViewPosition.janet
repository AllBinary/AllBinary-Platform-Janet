# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.view

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER [& args] (JR/call jfile "../../../org/allbinary/layer/AllBinaryLayer" "jstatic_NULL_ALLBINARY_LAYER" args))
(import ./ViewPositionBase :as ViewPositionBase)

# Java class ViewPosition
(var jproto nil)
(var jnew_3 nil)
(var jm_getInstanceD nil)
(var jm_getX nil)
(var jm_getY nil)
(var jm_getZ nil)
(var jm_getX2 nil)
(var jm_getY2 nil)
(var jm_getZ2 nil)
(var jm_setAllbinaryLayer nil)

    
(set jm_getInstanceD (fn jm_getInstanceD []
        (jnew_3 0 0 0)))
    
(set jnew_3 (fn jnew_3 [_x _y _z]
    (var this (JR/constructorTable @{:jclass "ViewPosition" :jname "org.allbinary.view.ViewPosition" :f_allbinaryLayer nil} jproto))
        (JR/initReceiver this ViewPositionBase/jproto ViewPositionBase/jnew_3 _x _y _z)
    (put this :f_allbinaryLayer (AllBinaryLayer/jstatic_NULL_ALLBINARY_LAYER))
    this))
    
(set jm_getX (fn jm_getX [this]
        (JR/invoke (this :f_allbinaryLayer) :jm_getXP)))
    
(set jm_getY (fn jm_getY [this]
        (JR/invoke (this :f_allbinaryLayer) :jm_getYP)))
    
(set jm_getZ (fn jm_getZ [this]
        (JR/invoke (this :f_allbinaryLayer) :jm_getZP)))
    
(set jm_getX2 (fn jm_getX2 [this]
        (JR/i32 (+ (JR/invoke this :jm_getX) (JR/invoke (this :f_allbinaryLayer) :jm_getWidth)))))
    
(set jm_getY2 (fn jm_getY2 [this]
        (JR/i32 (+ (JR/invoke this :jm_getY) (JR/invoke (this :f_allbinaryLayer) :jm_getHeight)))))
    
(set jm_getZ2 (fn jm_getZ2 [this]
        (JR/i32 (+ (JR/invoke this :jm_getZ) (JR/invoke (this :f_allbinaryLayer) :jm_getDepth)))))
    
(set jm_setAllbinaryLayer (fn jm_setAllbinaryLayer [this _allbinaryLayer]
        (set (this :f_allbinaryLayer) _allbinaryLayer)))

(set jproto (table/setproto @{:java-type "ViewPosition" :java-interfaces [] :jm_getX jm_getX :jm_getX_0 jm_getX :jm_getY jm_getY :jm_getY_0 jm_getY :jm_getZ jm_getZ :jm_getZ_0 jm_getZ :jm_getX2 jm_getX2 :jm_getX2_0 jm_getX2 :jm_getY2 jm_getY2 :jm_getY2_0 jm_getY2 :jm_getZ2 jm_getZ2 :jm_getZ2_0 jm_getZ2 :jm_setAllbinaryLayer jm_setAllbinaryLayer :types_jm_setAllbinaryLayer_1 ["Any" "Any" ]  :jm_setAllbinaryLayer_1 jm_setAllbinaryLayer} ViewPositionBase/jproto))



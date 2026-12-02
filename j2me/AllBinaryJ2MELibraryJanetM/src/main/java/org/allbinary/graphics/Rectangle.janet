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
# package org.allbinary.graphics

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))

# Java class Rectangle
(var jproto nil)
(var jnew_3 nil)
(var jm_getPoint nil)
(var jm_setPoint nil)
(var jm_getMaxX nil)
(var jm_getMaxY nil)
(var jm_getWidth nil)
(var jm_setWidth nil)
(var jm_getHeight nil)
(var jm_setHeight nil)
(var jm_toString nil)

    
(set jnew_3 (fn jnew_3 [_point _width _height]
    (var this (JR/constructorTable @{:jclass "Rectangle" :jname "org.allbinary.graphics.Rectangle" :f_point nil :f_width 0 :f_height 0} jproto))
    
    
    
        (set (this :f_point) _point)
        (set (this :f_width) _width)
        (set (this :f_height) _height)
    this))
    
(set jm_getPoint (fn jm_getPoint [this]
        (this :f_point)))
    
(set jm_setPoint (fn jm_setPoint [this _point]
        (set (this :f_point) _point)))
    
(set jm_getMaxX (fn jm_getMaxX [this]
        (JR/i32 (+ (JR/invoke (this :f_point) :jm_getX) (this :f_width)))))
    
(set jm_getMaxY (fn jm_getMaxY [this]
        (JR/i32 (+ (JR/invoke (this :f_point) :jm_getY) (this :f_height)))))
    
(set jm_getWidth (fn jm_getWidth [this]
        (this :f_width)))
    
(set jm_setWidth (fn jm_setWidth [this _width]
        (set (this :f_width) _width)))
    
(set jm_getHeight (fn jm_getHeight [this]
        (this :f_height)))
    
(set jm_setHeight (fn jm_setHeight [this _height]
        (set (this :f_height) _height)))
    
(set jm_toString (fn jm_toString [this]
        (var _stringBuffer (StringMaker/jnew_0))
        (JR/invoke _stringBuffer :jm_append (JR/invoke (JR/invoke this :jm_getPoint) :jm_toString))
        (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append ((CommonLabels/jm_getInstance) :f_WIDTH_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getWidth))
        (JR/invoke _stringBuffer :jm_append ((CommonSeps/jm_getInstance) :f_SPACE))
        (JR/invoke _stringBuffer :jm_append ((CommonLabels/jm_getInstance) :f_HEIGHT_LABEL))
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getHeight))
        (JR/invoke _stringBuffer :jm_append " MaxX: ")
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getMaxX))
        (JR/invoke _stringBuffer :jm_append " MaxY: ")
        (JR/invoke _stringBuffer :jm_appendint (JR/invoke this :jm_getMaxY))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto @{:java-type "Rectangle" :java-interfaces [] :jm_getPoint jm_getPoint :jm_getPoint_0 jm_getPoint :jm_setPoint jm_setPoint :types_jm_setPoint_1 ["Any" "GPoint" ]  :jm_setPoint_1 jm_setPoint :jm_getMaxX jm_getMaxX :jm_getMaxX_0 jm_getMaxX :jm_getMaxY jm_getMaxY :jm_getMaxY_0 jm_getMaxY :jm_getWidth jm_getWidth :jm_getWidth_0 jm_getWidth :jm_setWidth jm_setWidth :jm_setWidth_1 jm_setWidth :jm_getHeight jm_getHeight :jm_getHeight_0 jm_getHeight :jm_setHeight jm_setHeight :jm_setHeight_1 jm_setHeight :jm_toString jm_toString :jm_toString_0 jm_toString})



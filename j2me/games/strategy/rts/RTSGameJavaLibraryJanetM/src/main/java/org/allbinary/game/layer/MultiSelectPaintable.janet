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
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(import ./SelectionHudPaintable :as SelectionHudPaintable)

# Java class MultiSelectPaintable
(var jproto nil)
(var jnew_0 nil)
(var jm_updateMeasurement nil)
(var jm_update nil)
(var jm_clear nil)
(var jm_paint nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "MultiSelectPaintable" :f_rootNameList nil :f_totalCharArray nil :f_rootNamesString nil :f_TOTAL nil :f_backgroundColor 0 :f_totalWidth 0 :f_textLine2Y 0} jproto))
    (put this :f_rootNameList (BasicArrayListD/jnew_0))
    (put this :f_totalCharArray ((NullUtil/jm_getInstance) :f_NULL_CHAR_ARRAY))
    (put this :f_rootNamesString ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_TOTAL "Total Selected: ")
    (put this :f_backgroundColor (JR/className ((BasicColorFactory/jm_getInstance) :f_GREY)))
    
    
    (JR/superInit this (SelectionHudPaintable/jnew_0))
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        ((get SelectionHudPaintable/jproto :jm_updateMeasurement) this _graphics)
        (var _font (:jm_getFont _graphics))
        (set (this :f_totalWidth) (:jm_stringWidth _font (this :f_TOTAL)))
        (set (this :f_textLine2Y) (JR/i32 (+ (this :f_y) (:jm_getHeight _font))))))
    
(set jm_update (fn jm_update [this _list]
        (:jm_clear this)
        (var _size (:jm_size _list))
        (set (this :f_totalCharArray) (JR/className (:jm_getPrimitiveLongUtil this)))
        (do
            (var _index (JR/i32 (- (:jm_size _list) 1)))
            (while (>= _index 0)
                (do
            (var _rtsLayer (:jm_get _list _index))
            (if (not (:jm_contains (this :f_rootNameList) (:jm_getRootName _rtsLayer)))
                (do
                (:jm_add (this :f_rootNameList) (:jm_getRootName _rtsLayer)))))
                (do (set _index (JR/i32 (- _index 1))))))
        (var _COMMA_SEP ((CommonSeps/jm_getInstance) :f_COMMA_SEP))
        (var _stringBuffer (StringMaker/jnew_0))
        (do
            (var _index (JR/i32 (- (:jm_size (this :f_rootNameList)) 1)))
            (while (>= _index 0)
                (do
            (var _rootName (:jm_get (this :f_rootNameList) _index))
            (:jm_append _stringBuffer _rootName)
            (if (not= _index 0)
                (do
                (:jm_append _stringBuffer _COMMA_SEP))))
                (do (set _index (JR/i32 (- _index 1))))))
        (set (this :f_rootNamesString) (:jm_toString _stringBuffer))))
    
(set jm_clear (fn jm_clear [this]
        (:jm_clear (this :f_rootNameList))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (:jm_setColor _graphics (this :f_backgroundColor))
        (:jm_drawRect _graphics (:jm_getX this) (this :f_y) (:jm_getWidth this) (:jm_getHeight this))
        (:jm_setColor _graphics (:jm_getColor this))
        (:jm_drawString _graphics (this :f_TOTAL) (this :f_textX) (this :f_y) 0)
        (:jm_drawChars _graphics (this :f_totalCharArray) 0 (JR/className (:jm_getPrimitiveLongUtil this)) (JR/i32 (+ (this :f_textX) (this :f_totalWidth))) (this :f_y) 0)
        (:jm_drawString _graphics (this :f_rootNamesString) (this :f_textX) (this :f_textLine2Y) 0)))

(set jproto (table/setproto @{:jm_updateMeasurement jm_updateMeasurement :jm_update jm_update :jm_clear jm_clear :jm_paint jm_paint} SelectionHudPaintable/jproto))



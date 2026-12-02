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
# package org.allbinary.input.motion.button

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- BasicColorSetUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorSetUtil" "jm_getInstance" args))
(import ../../../../../org/allbinary/graphics/paint/Paintable :as Paintable)
(defn- TouchButtonFactory/jm_getInstance [& args] (JR/call jfile "./TouchButtonFactory" "jm_getInstance" args))

# Java class TouchButtonsPaintable
(var jproto nil)
(var jnew_1 nil)
(var jm_paint nil)

    
(set jnew_1 (fn jnew_1 [_basicColor]
    (var this (JR/constructorTable @{:jclass "TouchButtonsPaintable" :jname "org.allbinary.input.motion.button.TouchButtonsPaintable" :f_foregroundBasicColor nil :f_foregroundColor 0 :f_basicSetColorUtil nil :f_touchButtonFactory nil} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    
    
    (put this :f_basicSetColorUtil (BasicColorSetUtil/jm_getInstance))
    (put this :f_touchButtonFactory (TouchButtonFactory/jm_getInstance))
        (set (this :f_foregroundBasicColor) _basicColor)
        (set (this :f_foregroundColor) (JR/invoke _basicColor :jm_intValue))
    this))
    
(set jm_paint (fn jm_paint [this _graphics]
        (var _list (JR/invoke (this :f_touchButtonFactory) :jm_getList))
        (JR/invoke (this :f_basicSetColorUtil) :jm_setBasicColorP3 _graphics (this :f_foregroundBasicColor) (this :f_foregroundColor))
        (var _touchButton nil)
        (do
            (var _index (JR/invoke _list :jm_size))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _touchButton ((_list :f_objectArray) _index))
            (JR/invoke _touchButton :jm_paint _graphics))))
        (do
            (var _index (JR/invoke _list :jm_size))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _touchButton ((_list :f_objectArray) _index))
            (JR/invoke _touchButton :jm_paintHint _graphics))))))

(set jproto (table/setproto @{:java-type "TouchButtonsPaintable" :java-interfaces [] :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} Paintable/jproto))



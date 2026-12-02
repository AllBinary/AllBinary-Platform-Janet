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
# package org.allbinary.graphics.form.item

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ./ABTextItem :as ABTextItem)

# Java class SelectableTextItem
(var jproto nil)
(var jnew_5 nil)
(var jm_isFocusable nil)
(var jm_paintXY nil)

    
(set jnew_5 (fn jnew_5 [_label _layout _altText _backgroundBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "SelectableTextItem" :jname "org.allbinary.graphics.form.item.SelectableTextItem"} jproto))
        (JR/initReceiver this ABTextItem/jproto ABTextItem/jnew_5 _label _layout _altText _backgroundBasicColor _foregroundBasicColor)
    this))
    
(set jm_isFocusable (fn jm_isFocusable [this]
        true))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (var _stringComponent (JR/invoke this :jm_getLabelStringComponent))
        (if (not (nil? _stringComponent))
            (do
            (JR/invoke _graphics :jm_setColor (JR/invoke (JR/invoke _stringComponent :jm_getForegroundBasicColor) :jm_intValue))))
        (JR/invoke _graphics :jm_drawString (JR/invoke this :jm_getLabel) (JR/i32 (+ _x 2)) _y 0)))

(set jproto (table/setproto @{:java-type "SelectableTextItem" :java-interfaces [] :jm_isFocusable jm_isFocusable :jm_isFocusable_0 jm_isFocusable :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY} ABTextItem/jproto))



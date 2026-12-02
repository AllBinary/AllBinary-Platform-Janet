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
# package org.allbinary.graphics.form

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- J2MEUtil/jm_isJ2ME [& args] (JR/call jfile "../../../../org/allbinary/J2MEUtil" "jm_isJ2ME" args))
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- NullAnimationFactory/jm_getFactoryInstance [& args] (JR/call jfile "../../../../org/allbinary/animation/NullAnimationFactory" "jm_getFactoryInstance" args))
(defn- RectangleAdjustedAnimation/jnew_5 [& args] (JR/call jfile "../../../../org/allbinary/animation/vector/RectangleAdjustedAnimation" "jnew_5" args))
(defn- RectangleFilledAdjustedAnimation/jnew_5 [& args] (JR/call jfile "../../../../org/allbinary/animation/vector/RectangleFilledAdjustedAnimation" "jnew_5" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(import ./ScrollCurrentSelectionForm :as ScrollCurrentSelectionForm)
(defn- ItemPaintableFactory/jm_getInstance [& args] (JR/call jfile "./ItemPaintableFactory" "jm_getInstance" args))

# Java class CommandCurrentSelectionForm
(var jproto nil)
(var jnew_6 nil)
(var jm_updateMeasurement nil)
(var jm_initAnimations nil)
(var jm_addAll nil)
(var jm_addAt nil)
(var jm_updateAll nil)
(var jm_updateAt nil)
(var jm_getSelectedCommand nil)
(var jm_append nil)
(var jm_delete nil)
(var jm_deleteAll nil)
(var jm_insert nil)
(var jm_set nil)
(var jm_paint nil)
(var jm_paintItem nil)
(var jm_paintUnselectedItem nil)

    
(set jnew_6 (fn jnew_6 [_title _items _border _moveForSmallScreen _backgroundBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "CommandCurrentSelectionForm" :jname "org.allbinary.graphics.form.CommandCurrentSelectionForm" :f_selectedAnimationArray nil :f_unSelectedAnimationArray nil} jproto))
        (JR/initReceiver this ScrollCurrentSelectionForm/jproto ScrollCurrentSelectionForm/jnew_8 _title _items (ItemPaintableFactory/jm_getInstance) _border (JR/i32 (- 3)) _moveForSmallScreen _backgroundBasicColor _foregroundBasicColor)
    (put this :f_selectedAnimationArray (array/new-filled 16 nil))
    (put this :f_unSelectedAnimationArray (array/new-filled 16 nil))
        (JR/invoke this :jm_initAnimations)
        (JR/invoke this :jm_addAll _items)
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (JR/invoke this :jm_updateAll _graphics (JR/invoke this :jm_getAllitems))
        (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_updateMeasurement _graphics)))
    
(set jm_initAnimations (fn jm_initAnimations [this]
        (var _nullAnimation (JR/invoke (NullAnimationFactory/jm_getFactoryInstance) :jm_getInstance 0))
        (do
            (var _index (length (this :f_selectedAnimationArray)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set ((this :f_selectedAnimationArray) _index) _nullAnimation))))
        (do
            (var _index (length (this :f_unSelectedAnimationArray)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set ((this :f_unSelectedAnimationArray) _index) _nullAnimation))))))
    
(set jm_addAll (fn jm_addAll [this _items]
        (do
            (var _index (length _items))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (JR/invoke this :jm_addAt _index (_items _index)))))))
    
(set jm_addAt (fn jm_addAt [this _index _item]
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (var _buttonColor (_basicColorFactory :f_TRANSPARENT_GREY))
        (var _selectedButtonColor (_basicColorFactory :f_TRANSPARENT_RED))
        (var _width (JR/invoke _item :jm_getMinimumWidth))
        (var _height (JR/invoke _item :jm_getMinimumHeight))
        (var _adjustedBorder 3)
        (var _offset (JR/i32 (- (JR/add (this :f_halfBorder) _adjustedBorder true))))
        (var _rectWidth (JR/i32 (- (JR/add _width (this :f_border) true) _adjustedBorder)))
        (var _rectHeight (JR/i32 (- (JR/add _height (this :f_border) true) _adjustedBorder)))
        (if (or (J2MEUtil/jm_isJ2ME) (J2MEUtil/jm_isHTML))
            (do
            (set ((this :f_selectedAnimationArray) _index) (RectangleAdjustedAnimation/jnew_5 _rectWidth _rectHeight _offset _offset _selectedButtonColor)))
            (do
            (set ((this :f_selectedAnimationArray) _index) (RectangleFilledAdjustedAnimation/jnew_5 _rectWidth _rectHeight _offset _offset _selectedButtonColor))))
        (set _adjustedBorder 4)
        (if (or (J2MEUtil/jm_isJ2ME) (J2MEUtil/jm_isHTML))
            (do
            (set ((this :f_unSelectedAnimationArray) _index) (RectangleAdjustedAnimation/jnew_5 _rectWidth _rectHeight _offset _offset _buttonColor)))
            (do
            (set ((this :f_unSelectedAnimationArray) _index) (RectangleFilledAdjustedAnimation/jnew_5 _rectWidth _rectHeight _offset _offset _buttonColor))))))
    
(set jm_updateAll (fn jm_updateAll [this _graphics _items]
        (do
            (var _index (length _items))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (JR/invoke (_items _index) :jm_preMeasurement _graphics)
            (JR/invoke this :jm_updateAt _index (_items _index)))))))
    
(set jm_updateAt (fn jm_updateAt [this _index _item]
        (var _basicColorFactory (BasicColorFactory/jm_getInstance))
        (var _buttonColor (_basicColorFactory :f_TRANSPARENT_GREY))
        (var _selectedButtonColor (_basicColorFactory :f_TRANSPARENT_RED))
        (var _width (JR/invoke _item :jm_getMinimumWidth))
        (var _height (JR/invoke _item :jm_getMinimumHeight))
        (var _adjustedBorder 3)
        (var _offset (JR/i32 (- (JR/add (this :f_halfBorder) _adjustedBorder true))))
        (var _rectWidth (JR/i32 (- (JR/add _width (this :f_border) true) _adjustedBorder)))
        (var _rectHeight (JR/i32 (- (JR/add _height (this :f_border) true) _adjustedBorder)))
        (if (or (J2MEUtil/jm_isJ2ME) (J2MEUtil/jm_isHTML))
            (do
            (var _rectangleAdjustedAnimation ((this :f_selectedAnimationArray) _index))
            (JR/invoke _rectangleAdjustedAnimation :jm_setWidth _rectWidth)
            (JR/invoke _rectangleAdjustedAnimation :jm_setHeight _rectHeight)
            (JR/invoke _rectangleAdjustedAnimation :jm_setOffsetX _offset)
            (JR/invoke _rectangleAdjustedAnimation :jm_setOffsetY _offset)
            (JR/invoke _rectangleAdjustedAnimation :jm_setBasicColorP _selectedButtonColor))
            (do
            (var _rectangleAdjustedAnimation ((this :f_selectedAnimationArray) _index))
            (JR/invoke _rectangleAdjustedAnimation :jm_setWidth _rectWidth)
            (JR/invoke _rectangleAdjustedAnimation :jm_setHeight _rectHeight)
            (JR/invoke _rectangleAdjustedAnimation :jm_setOffsetX _offset)
            (JR/invoke _rectangleAdjustedAnimation :jm_setOffsetY _offset)
            (JR/invoke _rectangleAdjustedAnimation :jm_setBasicColorP _selectedButtonColor)))
        (set _adjustedBorder 4)
        (if (or (J2MEUtil/jm_isJ2ME) (J2MEUtil/jm_isHTML))
            (do
            (var _rectangleAdjustedAnimation ((this :f_unSelectedAnimationArray) _index))
            (JR/invoke _rectangleAdjustedAnimation :jm_setWidth _rectWidth)
            (JR/invoke _rectangleAdjustedAnimation :jm_setHeight _rectHeight)
            (JR/invoke _rectangleAdjustedAnimation :jm_setOffsetX _offset)
            (JR/invoke _rectangleAdjustedAnimation :jm_setOffsetY _offset)
            (JR/invoke _rectangleAdjustedAnimation :jm_setBasicColorP _buttonColor))
            (do
            (var _rectangleAdjustedAnimation ((this :f_unSelectedAnimationArray) _index))
            (JR/invoke _rectangleAdjustedAnimation :jm_setWidth _rectWidth)
            (JR/invoke _rectangleAdjustedAnimation :jm_setHeight _rectHeight)
            (JR/invoke _rectangleAdjustedAnimation :jm_setOffsetX _offset)
            (JR/invoke _rectangleAdjustedAnimation :jm_setOffsetY _offset)
            (JR/invoke _rectangleAdjustedAnimation :jm_setBasicColorP _buttonColor)))))
    
(set jm_getSelectedCommand (fn jm_getSelectedCommand [this]
        (var _index (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_getSelectedIndex))
        (var _commandTextItem (JR/invoke this :jm_get _index))
        (JR/invoke _commandTextItem :jm_getCommand)))
    
(set jm_append (fn jm_append [this _item]
        (var _result (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_append _item))
        (JR/invoke this :jm_addAt _result _item)
        _result))
    
(set jm_delete (fn jm_delete [this _itemNum]
        (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_delete _itemNum)))
    
(set jm_deleteAll (fn jm_deleteAll [this]
        (JR/invoke this :jm_initAnimations)
        (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_deleteAll)))
    
(set jm_insert (fn jm_insert [this _itemNum _item]
        (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_insert _itemNum _item)))
    
(set jm_set (fn jm_set [this _itemNum _item]
        (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_set _itemNum _item)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_paint _graphics)))
    
(set jm_paintItem (fn jm_paintItem [this _graphics _index _item _x _y]
        (JR/invoke ((this :f_selectedAnimationArray) _index) :jm_paintXY _graphics _x _y)
        (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_paintItem _graphics _index _item _x _y)))
    
(set jm_paintUnselectedItem (fn jm_paintUnselectedItem [this _graphics _index _item _x _y]
        (JR/invoke ((this :f_unSelectedAnimationArray) _index) :jm_paintXY _graphics _x _y)
        (JR/invokeFrom ScrollCurrentSelectionForm/jproto this :jm_paintUnselectedItem _graphics _index _item _x _y)))

(set jproto (table/setproto @{:java-type "CommandCurrentSelectionForm" :java-interfaces ["UpdateMyFontInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_initAnimations jm_initAnimations :jm_initAnimations_0 jm_initAnimations :jm_addAll jm_addAll :jm_addAll_1 jm_addAll :jm_addAt jm_addAt :types_jm_addAt_2 ["Any" "INT" "ABCustomItem" ]  :jm_addAt_2 jm_addAt :jm_updateAll jm_updateAll :types_jm_updateAll_2 ["Any" "Graphics" "[ABCustomItem" ]  :jm_updateAll_2 jm_updateAll :jm_updateAt jm_updateAt :types_jm_updateAt_2 ["Any" "INT" "ABCustomItem" ]  :jm_updateAt_2 jm_updateAt :jm_getSelectedCommand jm_getSelectedCommand :jm_getSelectedCommand_0 jm_getSelectedCommand :jm_append jm_append :types_jm_append_1 ["Any" "ABCustomItem" ]  :jm_append_1 jm_append :jm_delete jm_delete :jm_delete_1 jm_delete :jm_deleteAll jm_deleteAll :jm_deleteAll_0 jm_deleteAll :jm_insert jm_insert :types_jm_insert_2 ["Any" "INT" "ABCustomItem" ]  :jm_insert_2 jm_insert :jm_set jm_set :types_jm_set_2 ["Any" "INT" "ABCustomItem" ]  :jm_set_2 jm_set :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintItem jm_paintItem :types_jm_paintItem_5 ["Any" "Graphics" "INT" "ABCustomItem" "INT" "INT" ]  :jm_paintItem_5 jm_paintItem :jm_paintUnselectedItem jm_paintUnselectedItem :types_jm_paintUnselectedItem_5 ["Any" "Graphics" "INT" "ABCustomItem" "INT" "INT" ]  :jm_paintUnselectedItem_5 jm_paintUnselectedItem} ScrollCurrentSelectionForm/jproto))



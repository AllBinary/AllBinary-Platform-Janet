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
(defn- Processor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/canvas/Processor" "jm_getInstance" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(import ./ScrollSelectionForm :as ScrollSelectionForm)
(defn- ItemIndexDx/jm_getInstance [& args] (JR/call jfile "./ItemIndexDx" "jm_getInstance" args))
(defn- FormTypeFactory/jm_getInstance [& args] (JR/call jfile "./FormTypeFactory" "jm_getInstance" args))
(defn- VerticalFormProcessor/jnew_1 [& args] (JR/call jfile "./VerticalFormProcessor" "jnew_1" args))
(defn- VerticalItemIndexDx/jnew_1 [& args] (JR/call jfile "./VerticalItemIndexDx" "jnew_1" args))
(defn- HorizontalFormProcessor/jnew_1 [& args] (JR/call jfile "./HorizontalFormProcessor" "jnew_1" args))
(defn- HorizontalItemIndexDx/jnew_1 [& args] (JR/call jfile "./HorizontalItemIndexDx" "jnew_1" args))
(defn- TempHorizontalFormProcessor/jnew_1 [& args] (JR/call jfile "./TempHorizontalFormProcessor" "jnew_1" args))
(defn- TempHorizontalItemIndexDx/jnew_1 [& args] (JR/call jfile "./TempHorizontalItemIndexDx" "jnew_1" args))

# Java class ScrollCurrentSelectionForm
(var jproto nil)
(var jnew_8 nil)
(var jm_init nil)
(var jm_updateMeasurement nil)
(var jm_processTempHorizontalForm nil)
(var jm_processHorizontalForm nil)
(var jm_processVerticalForm nil)
(var jm_getXTempHorizontalForm nil)
(var jm_getXHorizontalForm nil)
(var jm_getXVerticalForm nil)
(var jm_getDiffX nil)
(var jm_getDx nil)
(var jm_getDy nil)
(var jm_paint nil)

    
(set jnew_8 (fn jnew_8 [_title _items _formPaintableFactory _border _adjustedExtraBorder _moveForSmallScreen _backgroundBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "ScrollCurrentSelectionForm" :jname "org.allbinary.graphics.form.ScrollCurrentSelectionForm" :f_moveForSmallScreen false :f_updateMyFontProcessor nil :f_myFontProcessor nil :f_processor nil :f_preItemIndexDx nil :f_dx 0 :f_dy 0 :f_maxWidth 0} jproto))
        (JR/initReceiver this ScrollSelectionForm/jproto ScrollSelectionForm/jnew_7 _title _items _formPaintableFactory _border _adjustedExtraBorder _backgroundBasicColor _foregroundBasicColor)
    
    (put this :f_updateMyFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_myFontProcessor (this :f_updateMyFontProcessor))
    (put this :f_processor (Processor/jm_getInstance))
    (put this :f_preItemIndexDx (ItemIndexDx/jm_getInstance))
    
    
    (put this :f_maxWidth 0)
        (set (this :f_moveForSmallScreen) _moveForSmallScreen)
    this))
    
(set jm_init (fn jm_init [this _rectangle _formType]
        (JR/invokeFrom ScrollSelectionForm/jproto this :jm_init _rectangle _formType)
        (var _formTypeFactory (FormTypeFactory/jm_getInstance))
        (if (= _formType (_formTypeFactory :f_TEMP_HORIZONTAL_FORM))
            (do
            (set (this :f_processor) (TempHorizontalFormProcessor/jnew_1 this))
            (set (this :f_preItemIndexDx) (TempHorizontalItemIndexDx/jnew_1 this)))
            (if (= _formType (_formTypeFactory :f_HORIZONTAL_FORM))
            (do
            (set (this :f_processor) (HorizontalFormProcessor/jnew_1 this))
            (set (this :f_preItemIndexDx) (HorizontalItemIndexDx/jnew_1 this)))
            (if (= _formType (_formTypeFactory :f_VERTICAL_CENTER_FORM))
            (do
            (set (this :f_processor) (VerticalFormProcessor/jnew_1 this))
            (set (this :f_preItemIndexDx) (VerticalItemIndexDx/jnew_1 this)))
            (if (= _formType (_formTypeFactory :f_NULL_FORM_TYPE))
            (do
            nil)
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (_formTypeFactory :f_UNK) this ((this :f_commonStrings) :f_INIT)))))))
        (set (this :f_myFontProcessor) (this :f_updateMyFontProcessor))))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_processTempHorizontalForm (fn jm_processTempHorizontalForm [this]
        (set (this :f_dx) (JR/add (JR/i32 (- (this :f_x) 30)) (brshift (JR/invoke (this :f_rectangle) :jm_getWidth) 1) true))
        (set (this :f_dy) (this :f_y))))
    
(set jm_processHorizontalForm (fn jm_processHorizontalForm [this]
        (var _size (JR/invoke this :jm_size))
        (var _totalWidth 0)
        (var _item nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _item (JR/invoke this :jm_get _index))
            (set _totalWidth (JR/i32 (+ _totalWidth (JR/add (JR/invoke _item :jm_getMinimumWidth) (this :f_border) true)))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_dx) (JR/i32 (- (JR/add (this :f_x) (brshift (JR/invoke (this :f_rectangle) :jm_getWidth) 1) true) (brshift _totalWidth 1))))
        (set (this :f_dy) (JR/add (this :f_y) (brshift (JR/invoke (this :f_rectangle) :jm_getHeight) 1) true))
        (if (this :f_moveForSmallScreen)
            (do
            (var _maxTitleHeight 175)
            (if (< (this :f_dy) _maxTitleHeight)
                (do
                (set (this :f_dy) _maxTitleHeight)))))))
    
(set jm_processVerticalForm (fn jm_processVerticalForm [this]
        (var _totalHeight 0)
        (var _size (JR/invoke this :jm_size))
        (var _item2 nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _item2 (JR/invoke this :jm_get _index))
            (if (< (this :f_maxWidth) (JR/invoke _item2 :jm_getMinimumWidth))
                (do
                (set (this :f_maxWidth) (JR/invoke _item2 :jm_getMinimumWidth))))
            (set _totalHeight (JR/i32 (+ _totalHeight (JR/add (JR/invoke _item2 :jm_getMinimumHeight) (this :f_border) true)))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (set (this :f_dx) (JR/idiv (JR/i32 (- (JR/invoke (this :f_rectangle) :jm_getWidth) (this :f_maxWidth))) 2))
        (if (> (JR/invoke this :jm_size) 0)
            (do
            (set (this :f_dy) (JR/add (this :f_y) (JR/idiv (JR/i32 (- (JR/invoke (this :f_rectangle) :jm_getHeight) _totalHeight)) 2) true))
            (if (this :f_moveForSmallScreen)
                (do
                (var _maxTitleHeight 175)
                (if (< (this :f_dy) _maxTitleHeight)
                    (do
                    (set (this :f_dy) _maxTitleHeight))))))
            (do
            (set (this :f_dy) (this :f_y))))))
    
(set jm_getXTempHorizontalForm (fn jm_getXTempHorizontalForm [this _index _item _dx _dy]
        (JR/invoke this :jm_getDiffX _item)))
    
(set jm_getXHorizontalForm (fn jm_getXHorizontalForm [this _index _item _dx _dy]
        0))
    
(set jm_getXVerticalForm (fn jm_getXVerticalForm [this _index _item _dx _dy]
        (JR/add (JR/invoke this :jm_getDiffX _item) (this :f_halfBorder) true)))
    
(set jm_getDiffX (fn jm_getDiffX [this _item]
        (brshift (JR/i32 (- (this :f_maxWidth) (JR/invoke _item :jm_getMinimumWidth))) 1)))
    
(set jm_getDx (fn jm_getDx [this]
        (this :f_dx)))
    
(set jm_getDy (fn jm_getDy [this]
        (this :f_dy)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (try
            (do
            (JR/invoke (this :f_processor) :jm_process)
            (var _delta 0)
            (var _deltaX (JR/invoke this :jm_getDx))
            (var _deltaY (JR/invoke this :jm_getDy))
            (var _size (JR/invoke this :jm_size))
            (var _formTypeFactory (FormTypeFactory/jm_getInstance))
            (var _item nil)
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (set _item (JR/invoke this :jm_get _index))
                (var _diffX (JR/invoke (this :f_preItemIndexDx) :jm_getDx _index _item (this :f_dx) (this :f_dy)))
                (if (= _index (JR/invoke this :jm_getSelectedIndex))
                    (do
                    (set _delta (JR/invoke this :jm_paintItem _graphics _index _item (JR/i32 (+ _deltaX _diffX)) _deltaY))
                    (JR/invoke (this :f_paintable) :jm_paint _graphics _index (JR/i32 (+ _deltaX _diffX)) _deltaY))
                    (do
                    (set _delta (JR/invoke this :jm_paintUnselectedItem _graphics _index _item (JR/i32 (+ _deltaX _diffX)) _deltaY))
                    (JR/invoke (this :f_paintable) :jm_paint _graphics _index (JR/i32 (+ _deltaX _diffX)) _deltaY)))
                (if (= (this :f_formType) (_formTypeFactory :f_TEMP_HORIZONTAL_FORM))
                    (do
                    nil)
                    (if (= (this :f_formType) (_formTypeFactory :f_HORIZONTAL_FORM))
                    (do
                    (set _deltaX _delta))
                    (if (= (this :f_formType) (_formTypeFactory :f_VERTICAL_CENTER_FORM))
                    (do
                    (set _deltaY _delta))
                    (do
                    (error (JR/newException "Exception" (_formTypeFactory :f_UNK))))))))
                    (do (set _index (JR/i32 (+ _index 1)))))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_canvasStrings) :f_PAINT) _e))))))

(set jproto (table/setproto @{:java-type "ScrollCurrentSelectionForm" :java-interfaces ["UpdateMyFontInterface" ] :jm_init jm_init :types_jm_init_2 ["Any" "Rectangle" "FormType" ]  :jm_init_2 jm_init :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_processTempHorizontalForm jm_processTempHorizontalForm :jm_processTempHorizontalForm_0 jm_processTempHorizontalForm :jm_processHorizontalForm jm_processHorizontalForm :jm_processHorizontalForm_0 jm_processHorizontalForm :jm_processVerticalForm jm_processVerticalForm :jm_processVerticalForm_0 jm_processVerticalForm :jm_getXTempHorizontalForm jm_getXTempHorizontalForm :types_jm_getXTempHorizontalForm_4 ["Any" "INT" "ABCustomItem" "INT" "INT" ]  :jm_getXTempHorizontalForm_4 jm_getXTempHorizontalForm :jm_getXHorizontalForm jm_getXHorizontalForm :types_jm_getXHorizontalForm_4 ["Any" "INT" "ABCustomItem" "INT" "INT" ]  :jm_getXHorizontalForm_4 jm_getXHorizontalForm :jm_getXVerticalForm jm_getXVerticalForm :types_jm_getXVerticalForm_4 ["Any" "INT" "ABCustomItem" "INT" "INT" ]  :jm_getXVerticalForm_4 jm_getXVerticalForm :jm_getDiffX jm_getDiffX :types_jm_getDiffX_1 ["Any" "ABCustomItem" ]  :jm_getDiffX_1 jm_getDiffX :jm_getDx jm_getDx :jm_getDx_0 jm_getDx :jm_getDy jm_getDy :jm_getDy_0 jm_getDy :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} ScrollSelectionForm/jproto))



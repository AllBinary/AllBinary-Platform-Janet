# Generated Code Do Not Modify
# package org.allbinary.graphics.form

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- J2MEUtil/jm_isJ2ME [& args] (JR/call jfile "../../../../org/allbinary/J2MEUtil" "jm_isJ2ME" args))
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(defn- NullPaintable/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(import ./ScrollSelectionForm :as ScrollSelectionForm)
(defn- ItemPaintableFactory/jm_getInstance [& args] (JR/call jfile "./ItemPaintableFactory" "jm_getInstance" args))
(defn- ItemIndexPaintable/jm_getInstance [& args] (JR/call jfile "./ItemIndexPaintable" "jm_getInstance" args))
(defn- MultipleScrollSelectionFormRectPaintable/jnew_1 [& args] (JR/call jfile "./MultipleScrollSelectionFormRectPaintable" "jnew_1" args))
(defn- FormTypeFactory/jm_getInstance [& args] (JR/call jfile "./FormTypeFactory" "jm_getInstance" args))
(defn- MultipleScrollSelectionFormVerticalPaintable/jnew_1 [& args] (JR/call jfile "./MultipleScrollSelectionFormVerticalPaintable" "jnew_1" args))
(defn- MultipleScrollSelectionFormHorizontalPaintable/jnew_1 [& args] (JR/call jfile "./MultipleScrollSelectionFormHorizontalPaintable" "jnew_1" args))

# Java class MultipleScrollSelectionHorizontalForm
(var jproto nil)
(var jnew_6 nil)
(var jm_createForm nil)
(var jm_fillRect nil)
(var jm_init nil)
(var jm_updateMeasurement nil)
(var jm_paintHorizontal nil)
(var jm_paintVertical nil)
(var jm_getStartIndex nil)
(var jm_paint nil)

    
(set jm_createForm (fn jm_createForm [_title _items _rectangle _formType _border _backgroundBasicColor _foregroundBasicColor]
        (var _scrollSelectionForm (jnew_6 _title _items (ItemPaintableFactory/jm_getInstance) _border _backgroundBasicColor _foregroundBasicColor))
        (JR/invoke _scrollSelectionForm :jm_init _rectangle _formType)
        _scrollSelectionForm))
    
(set jnew_6 (fn jnew_6 [_title _items _formPaintableFactory _border _backgroundBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "MultipleScrollSelectionHorizontalForm" :jname "org.allbinary.graphics.form.MultipleScrollSelectionHorizontalForm" :f_rectPaintable nil :f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable nil :f_backgroundColor 0 :f_myFontProcessor nil :f_logged false :f_fontHeight 0} jproto))
        (JR/initReceiver this ScrollSelectionForm/jproto ScrollSelectionForm/jnew_7 _title _items _formPaintableFactory _border 3 _backgroundBasicColor _foregroundBasicColor)
    (put this :f_rectPaintable (NullPaintable/jm_getInstance))
    (put this :f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable (ItemIndexPaintable/jm_getInstance))
    (put this :f_backgroundColor (JR/invoke ((BasicColorFactory/jm_getInstance) :f_TRANSPARENT_GREY) :jm_intValue))
    (put this :f_myFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_logged false)
    (put this :f_fontHeight 0)
        (if (or (J2MEUtil/jm_isJ2ME) (J2MEUtil/jm_isHTML))
            (do
            nil)
            (do
            (set (this :f_rectPaintable) (MultipleScrollSelectionFormRectPaintable/jnew_1 this))))
    this))
    
(set jm_fillRect (fn jm_fillRect [this _graphics]
        (JR/invoke _graphics :jm_setColor (this :f_backgroundColor))
        (JR/invoke _graphics :jm_fillRect (this :f_x) (this :f_y) (JR/invoke (this :f_rectangle) :jm_getWidth) (JR/invoke (this :f_rectangle) :jm_getHeight))))
    
(set jm_init (fn jm_init [this _rectangle _formType]
        (JR/invokeFrom ScrollSelectionForm/jproto this :jm_init _rectangle _formType)
        (var _formTypeFactory (FormTypeFactory/jm_getInstance))
        (if (= _formType (_formTypeFactory :f_HORIZONTAL_FORM))
            (do
            (set (this :f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable) (MultipleScrollSelectionFormHorizontalPaintable/jnew_1 this)))
            (if (= _formType (_formTypeFactory :f_VERTICAL_CENTER_FORM))
            (do
            (set (this :f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable) (MultipleScrollSelectionFormVerticalPaintable/jnew_1 this)))
            (if (= _formType (_formTypeFactory :f_NULL_FORM_TYPE))
            (do
            nil)
            (do
            (error (JR/newException "Exception" (_formTypeFactory :f_UNK)))))))))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (JR/invoke _graphics :jm_getFont))
        (set (this :f_fontHeight) (JR/invoke _font :jm_getHeight))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_paintHorizontal (fn jm_paintHorizontal [this _graphics _index _item _dx _dy]
    (var _dx _dx)
        (var _dx2 (JR/add (JR/invoke this :jm_paintItem _graphics _index _item _dx _dy) (this :f_border) true))
        (JR/invoke (this :f_paintable) :jm_paint _graphics _index _dx _dy)
        (set _dx _dx2)
        _dx))
    
(set jm_paintVertical (fn jm_paintVertical [this _graphics _index _item _dx _dy]
        (JR/invoke this :jm_paintItem _graphics _index _item _dx _dy)
        (JR/invoke (this :f_paintable) :jm_paint _graphics _index _dx _dy)
        _dx))
    
(set jm_getStartIndex (fn jm_getStartIndex [this]
        (JR/invoke this :jm_getSelectedIndex)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (try
            (do
            (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
            (var _start (JR/invoke this :jm_getStartIndex))
            (var _size (JR/invoke this :jm_size))
            (var _dx (this :f_x))
            (var _dy (this :f_y))
            (JR/invoke (this :f_rectPaintable) :jm_paint _graphics)
            (JR/invoke _graphics :jm_drawString (JR/invoke this :jm_getTitle) (this :f_x) (JR/i32 (- (this :f_y) (this :f_fontHeight))) 0)
            (var _item nil)
            (do
                (var _index _start)
                (while (< _index _size)
                    (do
                (set _item (JR/invoke this :jm_get _index))
                (if (>= _dx (JR/invoke (this :f_rectangle) :jm_getMaxX))
                    (do
                    (if (this :f_logged)
                        (do
                        nil)
                        (do
                        (set (this :f_logged) true)
                        (PreLogUtil/jm_put (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "painting beyond maxx: ") :jm_appendint (JR/invoke (this :f_rectangle) :jm_getMaxX)) :jm_toString) this ((this :f_canvasStrings) :f_PAINT))))))
                (set _dx (JR/invoke (this :f_multipleScrollSelectionHorizontalFormTypeItemIndexPaintable) :jm_paint _graphics _index _item _dx _dy)))
                    (do (set _index (JR/i32 (+ _index 1)))))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (PreLogUtil/jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_canvasStrings) :f_PAINT)))))))

(set jproto (table/setproto @{:java-type "MultipleScrollSelectionHorizontalForm" :java-interfaces ["UpdateMyFontInterface" ] :jm_fillRect jm_fillRect :types_jm_fillRect_1 ["Any" "Graphics" ]  :jm_fillRect_1 jm_fillRect :jm_init jm_init :types_jm_init_2 ["Any" "Rectangle" "FormType" ]  :jm_init_2 jm_init :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_paintHorizontal jm_paintHorizontal :types_jm_paintHorizontal_5 ["Any" "Graphics" "INT" "ABCustomItem" "INT" "INT" ]  :jm_paintHorizontal_5 jm_paintHorizontal :jm_paintVertical jm_paintVertical :types_jm_paintVertical_5 ["Any" "Graphics" "INT" "ABCustomItem" "INT" "INT" ]  :jm_paintVertical_5 jm_paintVertical :jm_getStartIndex jm_getStartIndex :jm_getStartIndex_0 jm_getStartIndex :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint} ScrollSelectionForm/jproto))



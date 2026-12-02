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
# package org.allbinary.graphics.draw

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- AndroidUtil/jm_isAndroid [& args] (JR/call jfile "../../../../org/allbinary/AndroidUtil" "jm_isAndroid" args))
(defn- J2MEUtil/jm_isHTML [& args] (JR/call jfile "../../../../org/allbinary/J2MEUtil" "jm_isHTML" args))
(defn- Anchor/jstatic_TOP_LEFT [& args] (JR/call jfile "../../../../org/allbinary/graphics/Anchor" "jstatic_TOP_LEFT" args))
(defn- OpenGLFeatureUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/opengles/OpenGLFeatureUtil" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_put [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_put" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))

# Java class DrawVerticalStringUtil
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_updateMeasurement nil)
(var jm_paintVerticle nil)
(var jm_drawCenterString nil)
(var jm_drawCenterStrings nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "DrawVerticalStringUtil" :jname "org.allbinary.graphics.draw.DrawVerticalStringUtil" :f_EMPTY_STRING nil :f_anchor 0 :f_charHeight 0 :f_offsetY 0 :f_offsetXArray nil} jproto))
    (put this :f_EMPTY_STRING ((StringUtil/jm_getInstance) :f_EMPTY_STRING))
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
    
    
    (put this :f_offsetXArray ((NullUtil/jm_getInstance) :f_NULL_INT_ARRAY))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics _string]
        (var _openGLFeatureUtil (OpenGLFeatureUtil/jm_getInstance))
        (var _font (JR/invoke _graphics :jm_getFont))
        (set (this :f_charHeight) (JR/invoke _font :jm_getHeight))
        (set (this :f_offsetY) 0)
        (if (J2MEUtil/jm_isHTML)
            (do
            (set (this :f_charHeight) (JR/i32 (+ (this :f_charHeight) 1))))
            (if (JR/invoke _openGLFeatureUtil :jm_isAnyThreed)
            (do
            (set (this :f_charHeight) (JR/i32 (+ (this :f_charHeight) 2)))
            (if (AndroidUtil/jm_isAndroid)
                (do
                nil)
                (do
                (set (this :f_offsetY) (JR/i32 (+ 2 (JR/idiv (JR/i32 (* (this :f_charHeight) 2)) 3)))))))))
        (var _size (length _string))
        (var _aChar 0)
        (var _offsetXArray (JR/tagArray "I" (array/new-filled _size 0)))
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (set _aChar (get _string _index))
            (if (JR/invoke _openGLFeatureUtil :jm_isAnyThreed)
                (do
                (set (_offsetXArray _index) (JR/idiv (JR/invoke _font :jm_charWidth _aChar) 2)))))
                (do (set _index (JR/i32 (- _index 1))))))
        (set (this :f_offsetXArray) _offsetXArray)))
    
(set jm_paintVerticle (fn jm_paintVerticle [this _graphics _string _x _y _anchor]
        (var _size (length _string))
        (var _aChar 0)
        (do
            (var _index (JR/i32 (- _size 1)))
            (while (>= _index 0)
                (do
            (set _aChar (get _string _index))
            (JR/invoke _graphics :jm_drawChar _aChar (JR/i32 (+ _x ((this :f_offsetXArray) _index))) (JR/i32 (+ (JR/i32 (+ _y (JR/i32 (* (this :f_charHeight) _index)))) (this :f_offsetY))) _anchor))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_drawCenterString (fn jm_drawCenterString [this _graphics _string _offset _length _x _y]
        (var _width (brshift (JR/invoke (JR/invoke _graphics :jm_getFont) :jm_substringWidth _string _offset _length) 1))
        (try
            (do
            (JR/invoke _graphics :jm_drawSubstring _string _offset _length (JR/i32 (- _x _width)) _y (this :f_anchor)))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (PreLogUtil/jm_put (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append "Exception: stringLength: ") :jm_appendint (length _string)) :jm_append " offset: ") :jm_appendint _offset) :jm_append " currentLength: ") :jm_appendint _length) :jm_toString) this "drawCenterString"))))))
    
(set jm_drawCenterStrings (fn jm_drawCenterStrings [this _graphics _stringArray _maxWidth _x _y]
        (var _extraLines 0)
        (do
            (var _index 0)
            (while (< _index (length _stringArray))
                (do
            (var _string (_stringArray _index))
            (if (not= _string (this :f_EMPTY_STRING))
                (do
                (var _width (JR/invoke (JR/invoke _graphics :jm_getFont) :jm_stringWidth _string))
                (var _minTotalLines 1)
                (if (> _width _maxWidth)
                    (do
                    (set _minTotalLines (JR/i32 (+ (JR/idiv _width _maxWidth) 1)))))
                (var _linePortion (JR/idiv (length _string) _minTotalLines))
                (var _offset 0)
                (var _currentLength _linePortion)
                (var _size (length _string))
                (do
                    (while (< _offset _size)
                        (do
                    (if (> (JR/i32 (+ _offset _currentLength)) _size)
                        (do
                        (set _currentLength (JR/i32 (- _size _offset)))))
                    (if (not= (JR/i32 (+ _offset _currentLength)) _size)
                        (do
                        (do
                            (while (and (> _currentLength 0) (not= (JR/invoke (_stringArray _index) :jm_charAt (JR/i32 (+ _offset _currentLength))) (get " " 0)))
                                (do
                            (set _currentLength (JR/i32 (- _currentLength 1))))))
                        (if (<= _currentLength 4)
                            (do
                            (set _currentLength _linePortion)))))
                    (JR/invoke this :jm_drawCenterString _graphics _string _offset _currentLength _x (JR/i32 (+ _y (JR/i32 (* (JR/i32 (+ _index (do (def jold _extraLines) (set _extraLines (JR/i32 (+ _extraLines 1))) jold))) (this :f_charHeight))))))
                    (set _offset (JR/i32 (+ _offset _currentLength)))
                    (set _currentLength _linePortion))))
                (set _extraLines (JR/i32 (- _extraLines 1))))))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto @{:java-type "DrawVerticalStringUtil" :java-interfaces [] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_2 ["Any" "Graphics" "String" ]  :jm_updateMeasurement_2 jm_updateMeasurement :jm_paintVerticle jm_paintVerticle :types_jm_paintVerticle_5 ["Any" "Graphics" "String" "INT" "INT" "INT" ]  :jm_paintVerticle_5 jm_paintVerticle :jm_drawCenterString jm_drawCenterString :types_jm_drawCenterString_6 ["Any" "Graphics" "String" "INT" "INT" "INT" "INT" ]  :jm_drawCenterString_6 jm_drawCenterString :jm_drawCenterStrings jm_drawCenterStrings :types_jm_drawCenterStrings_5 ["Any" "Graphics" "[String" "INT" "INT" "INT" ]  :jm_drawCenterStrings_5 jm_drawCenterStrings})



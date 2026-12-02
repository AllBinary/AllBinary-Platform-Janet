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
# package org.allbinary.game.score

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Anchor/jstatic_TOP_LEFT [& args] (JR/call jfile "../../../../org/allbinary/graphics/Anchor" "jstatic_TOP_LEFT" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- MyFontProcessor/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/MyFontProcessor" "jm_getInstance" args))
(defn- UpdateMyFontProcessor/jnew_1 [& args] (JR/call jfile "../../../../org/allbinary/graphics/font/UpdateMyFontProcessor" "jnew_1" args))
(import ../../../../org/allbinary/graphics/paint/Paintable :as Paintable)
(defn- NullHighScoresSingletonFactory/jm_getInstance [& args] (JR/call jfile "./NullHighScoresSingletonFactory" "jm_getInstance" args))

# Java class HighScoresPaintable
(var jproto nil)
(var jnew_0 nil)
(var jm_updateMeasurement nil)
(var jm_onEvent nil)
(var jm_paint nil)
(var jm_setBasicColorP nil)
(var jm_getBasicColorP nil)
(var jm_setHighScores nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "HighScoresPaintable" :jname "org.allbinary.game.score.HighScoresPaintable" :f_displayInfoSingleton nil :f_myFontProcessor nil :f_basicColor nil :f_highScores nil :f_anchor 0 :f_charHeight 0} jproto))
    (JR/initReceiver this Paintable/jproto Paintable/jnew_0)
    (put this :f_displayInfoSingleton (DisplayInfoSingleton/jm_getInstance))
    (put this :f_myFontProcessor (UpdateMyFontProcessor/jnew_1 this))
    (put this :f_basicColor ((BasicColorFactory/jm_getInstance) :f_WHITE))
    (put this :f_highScores (NullHighScoresSingletonFactory/jm_getInstance))
    (put this :f_anchor (Anchor/jstatic_TOP_LEFT))
    
    this))
    
(set jm_updateMeasurement (fn jm_updateMeasurement [this _graphics]
        (var _font (JR/invoke _graphics :jm_getFont))
        (set (this :f_charHeight) (JR/invoke _font :jm_getHeight))
        (set (this :f_myFontProcessor) (MyFontProcessor/jm_getInstance))))
    
(set jm_onEvent (fn jm_onEvent [this _eventObject]
        (var _colorChangeEvent _eventObject)
        (set (this :f_basicColor) (JR/invoke _colorChangeEvent :jm_getBasicColorP))))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke (this :f_myFontProcessor) :jm_process _graphics)
        (var _width (JR/invoke (this :f_displayInfoSingleton) :jm_getLastWidth))
        (var _height (JR/invoke (this :f_displayInfoSingleton) :jm_getLastHeight))
        (JR/invoke _graphics :jm_setColor (JR/invoke (JR/invoke this :jm_getBasicColorP) :jm_intValue))
        (var _heading (JR/invoke (this :f_highScores) :jm_getHeading))
        (var _topScoresWidth (brshift (JR/invoke (JR/invoke _graphics :jm_getFont) :jm_stringWidth _heading) 1))
        (var _charHeight (this :f_charHeight))
        (JR/invoke _graphics :jm_drawString _heading (JR/i32 (- (brshift _width 1) _topScoresWidth)) _charHeight (this :f_anchor))
        (JR/invoke _graphics :jm_drawString (JR/invoke (this :f_highScores) :jm_getColumnOneHeading) 10 (JR/i32 (* _charHeight 3)) (this :f_anchor))
        (var _columnTwoHeading (JR/invoke (this :f_highScores) :jm_getColumnTwoHeading))
        (var _columnTwoHeadingWidth (JR/invoke (JR/invoke _graphics :jm_getFont) :jm_stringWidth _columnTwoHeading))
        (JR/invoke _graphics :jm_drawString _columnTwoHeading (JR/i32 (- (JR/i32 (- _width 10)) _columnTwoHeadingWidth)) (JR/i32 (* _charHeight 3)) (this :f_anchor))
        (var _index 4)
        (var _largestSecondColumnWidth _columnTwoHeadingWidth)
        (var _list (JR/invoke (this :f_highScores) :jm_getList))
        (var _size (JR/invoke _list :jm_size))
        (var _vectorIndex 0)
        (var _highScore nil)
        (do
            (while (and (< _vectorIndex _size) (< (JR/i32 (* _charHeight _index)) (JR/i32 (- _height (JR/i32 (* _charHeight 2))))))
                (do
            (set _highScore ((_list :f_objectArray) _vectorIndex))
            (var _nextScoreWidth (JR/invoke (JR/invoke _graphics :jm_getFont) :jm_stringWidth (JR/invoke _highScore :jm_getScoreString)))
            (if (> _nextScoreWidth _largestSecondColumnWidth)
                (do
                (set _largestSecondColumnWidth _nextScoreWidth)))
            (set _vectorIndex (JR/i32 (+ _vectorIndex 1))))))
        (set _vectorIndex 0)
        (do
            (while (and (< _vectorIndex _size) (< (JR/i32 (* _charHeight _index)) (JR/i32 (- _height (JR/i32 (* _charHeight 2))))))
                (do
            (set _highScore ((_list :f_objectArray) _vectorIndex))
            (JR/invoke _graphics :jm_drawString (JR/invoke _highScore :jm_getName) 10 (JR/i32 (* _charHeight _index)) (this :f_anchor))
            (JR/invoke _graphics :jm_drawString (JR/invoke _highScore :jm_getScoreString) (JR/i32 (- (JR/i32 (- _width 10)) _largestSecondColumnWidth)) (JR/i32 (* _charHeight _index)) (this :f_anchor))
            (set _index (JR/i32 (+ _index 1)))
            (set _vectorIndex (JR/i32 (+ _vectorIndex 1))))))))
    
(set jm_setBasicColorP (fn jm_setBasicColorP [this _basicColor]
        (set (this :f_basicColor) _basicColor)))
    
(set jm_getBasicColorP (fn jm_getBasicColorP [this]
        (this :f_basicColor)))
    
(set jm_setHighScores (fn jm_setHighScores [this _highScores]
        (set (this :f_highScores) _highScores)))

(set jproto (table/setproto @{:java-type "HighScoresPaintable" :java-interfaces ["ColorChangeListener" "UpdateMyFontInterface" ] :jm_updateMeasurement jm_updateMeasurement :types_jm_updateMeasurement_1 ["Any" "Graphics" ]  :jm_updateMeasurement_1 jm_updateMeasurement :jm_onEvent jm_onEvent :types_jm_onEvent_1 ["Any" "AllBinaryEventObject" ]  :jm_onEvent_1 jm_onEvent :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_setBasicColorP jm_setBasicColorP :types_jm_setBasicColorP_1 ["Any" "BasicColor" ]  :jm_setBasicColorP_1 jm_setBasicColorP :jm_getBasicColorP jm_getBasicColorP :jm_getBasicColorP_0 jm_getBasicColorP :jm_setHighScores jm_setHighScores :types_jm_setHighScores_1 ["Any" "HighScores" ]  :jm_setHighScores_1 jm_setHighScores} Paintable/jproto))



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
(defn- J2MEUtil/jm_isJ2ME [& args] (JR/call jfile "../../../../../org/allbinary/J2MEUtil" "jm_isJ2ME" args))
(import ../../../../../org/allbinary/game/displayable/canvas/GameCommandCanvas :as GameCommandCanvas)
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))
(defn- PlatformKeyFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/PlatformKeyFactory" "jm_getInstance" args))
(defn- TextItemVisitor/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/item/validation/TextItemVisitor" "jnew_0" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- ABTextFieldItem/jnew_10 [& args] (JR/call jfile "./ABTextFieldItem" "jnew_10" args))

# Java class CustomTextBox
(var jproto nil)
(var jnew_8 nil)
(var jm_submit nil)
(var jm_onEventRaw nil)
(var jm_keyPressed nil)
(var jm_keyReleased nil)
(var jm_keyRepeated nil)
(var jm_keyPressedByDevice nil)
(var jm_keyReleasedByDevice nil)
(var jm_paint nil)
(var jm_paintXY nil)
(var jm_getTextFieldItem nil)

    
(set jnew_8 (fn jnew_8 [_cmdListener _label _text _maxSize _constraints _font _backgroundBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "CustomTextBox" :jname "org.allbinary.graphics.form.item.CustomTextBox" :f_textFieldItem nil :f_inputFactory nil} jproto))
        (JR/initReceiver this GameCommandCanvas/jproto GameCommandCanvas/jnew_4 _cmdListener _label _backgroundBasicColor _foregroundBasicColor)
    
    (put this :f_inputFactory (InputFactory/jm_getInstance))
        (var _stringUtil (StringUtil/jm_getInstance))
        (var _textFieldItem (ABTextFieldItem/jnew_10 this (TextItemVisitor/jnew_0) (_stringUtil :f_EMPTY_STRING) (_stringUtil :f_EMPTY_STRING) _maxSize 0 (_stringUtil :f_EMPTY_STRING) _font _backgroundBasicColor _foregroundBasicColor))
        (JR/invoke _textFieldItem :jm_setString _text)
        (set (this :f_textFieldItem) _textFieldItem)
        (JR/invoke this :jm_setTitle _label)
    this))
    
(set jm_submit (fn jm_submit [this]
    nil))
    
(set jm_onEventRaw (fn jm_onEventRaw [this _keyCode _deviceId _repeated]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_commonStrings) :f_START)) :jm_appendint _keyCode) :jm_toString) this "onEvent")
        (JR/invoke this :jm_keyPressedByDevice _keyCode _deviceId)))
    
(set jm_keyPressed (fn jm_keyPressed [this _keyCode]
        (JR/invoke this :jm_keyPressedByDevice _keyCode 0)))
    
(set jm_keyReleased (fn jm_keyReleased [this _keyCode]
        (JR/invoke this :jm_keyReleasedByDevice _keyCode 0)))
    
(set jm_keyRepeated (fn jm_keyRepeated [this _keyCode]
        (JR/invoke this :jm_keyRepeatedByDevice _keyCode 0)))
    
(set jm_keyPressedByDevice (fn jm_keyPressedByDevice [this _keyCode _deviceId]
        (try
            (do
            (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((CommonSeps/jm_getInstance) :f_SPACE)) :jm_appendint _keyCode) :jm_toString) this ((this :f_gameInputStrings) :f_KEY_PRESSED))
            (var _platformKeyFactory (PlatformKeyFactory/jm_getInstance))
            (var _input (JR/invoke (this :f_inputFactory) :jm_getInstanceById _keyCode))
            (if (JR/invoke _platformKeyFactory :jm_isSubmission _input)
                (do
                (JR/invoke this :jm_submit))
                (do
                (JR/invoke (this :f_textFieldItem) :jm_keyPressed _keyCode))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_gameInputStrings) :f_KEY_PRESSED) _e))))))
    
(set jm_keyReleasedByDevice (fn jm_keyReleasedByDevice [this _keyCode _deviceId]
    nil))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invoke _graphics :jm_setColor (this :f_backgroundColor))
        (JR/invoke _graphics :jm_fillRect 0 0 (JR/invoke (this :f_displayInfo) :jm_getLastWidth) (JR/invoke (this :f_displayInfo) :jm_getLastHeight))
        (JR/invoke _graphics :jm_setColor (this :f_foregroundColor))
        (if (not (J2MEUtil/jm_isJ2ME))
            (do
            (JR/invoke _graphics :jm_drawString (JR/invoke this :jm_getTitle) 8 1 0)))
        (JR/invoke this :jm_paintXY _graphics 8 (JR/i32 (+ (JR/invoke (JR/invoke _graphics :jm_getFont) :jm_getHeight) 2)))
        (JR/invokeFrom GameCommandCanvas/jproto this :jm_paint _graphics)))
    
(set jm_paintXY (fn jm_paintXY [this _graphics _x _y]
        (JR/invoke (this :f_textFieldItem) :jm_paintXY _graphics _x _y)))
    
(set jm_getTextFieldItem (fn jm_getTextFieldItem [this]
        (this :f_textFieldItem)))

(set jproto (table/setproto @{:java-type "CustomTextBox" :java-interfaces ["RawKeyEventListener" ] :jm_submit jm_submit :jm_submit_0 jm_submit :jm_onEventRaw jm_onEventRaw :jm_onEventRaw_3 jm_onEventRaw :jm_keyPressed jm_keyPressed :jm_keyPressed_1 jm_keyPressed :jm_keyReleased jm_keyReleased :jm_keyReleased_1 jm_keyReleased :jm_keyRepeated jm_keyRepeated :jm_keyRepeated_1 jm_keyRepeated :jm_keyPressedByDevice jm_keyPressedByDevice :jm_keyPressedByDevice_2 jm_keyPressedByDevice :jm_keyReleasedByDevice jm_keyReleasedByDevice :jm_keyReleasedByDevice_2 jm_keyReleasedByDevice :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_paintXY jm_paintXY :types_jm_paintXY_3 ["Any" "Graphics" "INT" "INT" ]  :jm_paintXY_3 jm_paintXY :jm_getTextFieldItem jm_getTextFieldItem :jm_getTextFieldItem_0 jm_getTextFieldItem} GameCommandCanvas/jproto))



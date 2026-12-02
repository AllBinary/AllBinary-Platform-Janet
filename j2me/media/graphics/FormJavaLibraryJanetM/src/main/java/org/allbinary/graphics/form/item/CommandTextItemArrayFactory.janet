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
(defn- ImageItem/jstatic_LAYOUT_DEFAULT [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/ImageItem" "jstatic_LAYOUT_DEFAULT" args))
(defn- DisplayInfoSingleton/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/displayable/DisplayInfoSingleton" "jm_getInstance" args))
(defn- ScreenInfo/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/form/ScreenInfo" "jm_getInstance" args))
(defn- VectorUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/VectorUtil" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ../../../../../java/lang/Boolean :as Boolean)
(defn- CommandTextItem/jnew_5 [& args] (JR/call jfile "./CommandTextItem" "jnew_5" args))

# Java class CommandTextItemArrayFactory
(var jproto nil)
(var jnew_1 nil)
(var jm_getInstance nil)

    
(set jnew_1 (fn jnew_1 [_visitorInterface]
    (var this (JR/constructorTable @{:jclass "CommandTextItemArrayFactory" :jname "org.allbinary.graphics.form.item.CommandTextItemArrayFactory" :f_list nil :f_visitorInterface nil} jproto))
    (put this :f_list (BasicArrayListD/jnew_0))
    
        (set (this :f_visitorInterface) _visitorInterface)
    this))
    
(set jm_getInstance (fn jm_getInstance [this _vector _backgroundBasicColor _foregroundBasicColor]
        (var _vectorUtil (VectorUtil/jm_getInstance))
        (var _size (JR/invoke _vectorUtil :jm_getSize _vector))
        (JR/invoke (this :f_list) :jm_clear)
        (var _textItem nil)
        (var _priorityLimit 7)
        (var _displayInfo (DisplayInfoSingleton/jm_getInstance))
        (var _isLargeEnoughDisplayForBigMenu (or (and (JR/invoke _displayInfo :jm_isPortrait) (>= (JR/invoke _displayInfo :jm_getLastHeight) ((ScreenInfo/jm_getInstance) :f_MEDIUM_WIDTH))) (and (not (JR/invoke _displayInfo :jm_isPortrait)) (>= (JR/invoke _displayInfo :jm_getLastWidth) ((ScreenInfo/jm_getInstance) :f_MEDIUM_WIDTH)))))
        (if (and (not _isLargeEnoughDisplayForBigMenu) (> _size 3))
            (do
            (set _priorityLimit 3)))
        (var _command nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _command (JR/invoke _vectorUtil :jm_elementAt _vector _index))
            (if (< (JR/invoke _command :jm_getPriority) _priorityLimit)
                (do
                (var _aBoolean (JR/invoke (this :f_visitorInterface) :jm_visit _command))
                (if (JR/invoke _aBoolean :jm_booleanValue)
                    (do
                    (set _textItem (CommandTextItem/jnew_5 _command (ImageItem/jstatic_LAYOUT_DEFAULT) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) _backgroundBasicColor _foregroundBasicColor))
                    (JR/invoke (this :f_list) :jm_add _textItem))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (var _textItemArray (array/new-filled (JR/invoke (this :f_list) :jm_size) nil))
        (var _size2 (length _textItemArray))
        (do
            (var _index 0)
            (while (< _index _size2)
                (do
            (set (_textItemArray _index) (((this :f_list) :f_objectArray) _index)))
                (do (set _index (JR/i32 (+ _index 1))))))
        _textItemArray))

(set jproto @{:java-type "CommandTextItemArrayFactory" :java-interfaces [] :jm_getInstance jm_getInstance :types_jm_getInstance_3 ["Any" "Any" "BasicColor" "BasicColor" ]  :jm_getInstance_3 jm_getInstance})



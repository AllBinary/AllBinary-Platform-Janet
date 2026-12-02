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
# package org.allbinary.game.score.displayable

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- Font/jm_getDefaultFont [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/Font" "jm_getDefaultFont" args))
(defn- TextField/jstatic_ANY [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/TextField" "jstatic_ANY" args))
(defn- PostGameCommandFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/PostGameCommandFactory" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(import ../../../../../org/allbinary/graphics/form/item/CustomTextBox :as CustomTextBox)
(defn- NullPaintable/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/NullPaintable" "jm_getInstance" args))
(defn- SimpleTextPaintable/jnew_2 [& args] (JR/call jfile "../../../../../org/allbinary/graphics/paint/SimpleTextPaintable" "jnew_2" args))
(defn- VirtualKeyboardEventHandler/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/input/event/VirtualKeyboardEventHandler" "jm_getInstance" args))
(defn- OperatingSystemFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/os/OperatingSystemFactory" "jm_getInstance" args))
(defn- InApplicationPurchaseFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/system/security/licensing/InApplicationPurchaseFactory" "jm_getInstance" args))
(defn- HighScoreUtil/jnew_7 [& args] (JR/call jfile "./HighScoreUtil" "jnew_7" args))
(defn- HighScoreUtil/jstatic_SUBMIT_TEXTBOX_COMMAND [& args] (JR/call jfile "./HighScoreUtil" "jstatic_SUBMIT_TEXTBOX_COMMAND" args))

# Java class HighScoreTextBox
(var jproto nil)
(var jnew_9 nil)
(var jm_initCommands nil)
(var jm_open nil)
(var jm_close nil)
(var jm_update nil)
(var jm_paint nil)
(var jm_saveHighScore nil)
(var jm_submit nil)

    
(set jnew_9 (fn jnew_9 [_highScoresFactoryInterface _highScoresHelper _abeClientInformation _gameInfo _cmdListener _name _highScore _backgrounBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "HighScoreTextBox" :jname "org.allbinary.game.score.displayable.HighScoreTextBox" :f_virtualKeyboardEventHandler nil :f_highScoreUtil nil :f_pleaseWait nil :f_paintable nil :f_submitted false} jproto))
        (JR/initReceiver this CustomTextBox/jproto CustomTextBox/jnew_8 _cmdListener "New High Score Enter Name:" _name 12 (TextField/jstatic_ANY) (Font/jm_getDefaultFont) _backgrounBasicColor _foregroundBasicColor)
    (put this :f_virtualKeyboardEventHandler (VirtualKeyboardEventHandler/jm_getInstance))
    
    (put this :f_pleaseWait (SimpleTextPaintable/jnew_2 ((this :f_commonStrings) :f_PLEASE_WAIT) ((BasicColorFactory/jm_getInstance) :f_WHITE)))
    (put this :f_paintable (NullPaintable/jm_getInstance))
    (put this :f_submitted false)
        (set (this :f_highScoreUtil) (HighScoreUtil/jnew_7 _highScoresFactoryInterface _highScoresHelper _abeClientInformation _gameInfo _cmdListener _name _highScore))
        (var _operatingSystemInterface (JR/invoke (OperatingSystemFactory/jm_getInstance) :jm_getOperatingSystemInstance))
        (if (JR/invoke _operatingSystemInterface :jm_isOverScan)
            (do
            (var _username (JR/invoke (InApplicationPurchaseFactory/jm_getInstance) :jm_getUserName))
            (JR/invoke (JR/invoke this :jm_getTextFieldItem) :jm_setString _username)))
    this))
    
(set jm_initCommands (fn jm_initCommands [this _cmdListener]
        (JR/invoke this :jm_removeAllCommands)
        (JR/invoke (PostGameCommandFactory/jm_getInstance) :jm_addCommands this)
        (JR/invoke this :jm_addCommand (HighScoreUtil/jstatic_SUBMIT_TEXTBOX_COMMAND))
        (JR/invoke this :jm_setCommandListener _cmdListener)))
    
(set jm_open (fn jm_open [this]
        (JR/invoke (this :f_virtualKeyboardEventHandler) :jm_open)
        (set (this :f_paintable) (NullPaintable/jm_getInstance))
        (JR/invokeFrom CustomTextBox/jproto this :jm_open)))
    
(set jm_close (fn jm_close [this]
        (JR/invoke (this :f_virtualKeyboardEventHandler) :jm_close)
        (set (this :f_paintable) (this :f_pleaseWait))
        (JR/invoke (this :f_repaintBehavior) :jm_onChangeRepaint this)
        (JR/invokeFrom CustomTextBox/jproto this :jm_close)
        (JR/invoke this :jm_removeCommand (HighScoreUtil/jstatic_SUBMIT_TEXTBOX_COMMAND))
        (JR/invoke this :jm_update)
        (if (this :f_submitted)
            (do
            (JR/invoke (this :f_highScoreUtil) :jm_saveHighScore))
            (do
            nil))
        (set (this :f_paintable) (NullPaintable/jm_getInstance))
        (JR/invoke (this :f_repaintBehavior) :jm_onChangeRepaint this)))
    
(set jm_update (fn jm_update [this]
        (var _name (JR/invoke (JR/invoke this :jm_getTextFieldItem) :jm_getString))
        (JR/invoke (this :f_highScoreUtil) :jm_update _name)
        (JR/invokeFrom CustomTextBox/jproto this :jm_update)))
    
(set jm_paint (fn jm_paint [this _graphics]
        (JR/invokeFrom CustomTextBox/jproto this :jm_paint _graphics)
        (JR/invoke (this :f_paintable) :jm_paint _graphics)))
    
(set jm_saveHighScore (fn jm_saveHighScore [this]
        (JR/invoke (this :f_highScoreUtil) :jm_saveHighScore)))
    
(set jm_submit (fn jm_submit [this]
        (JR/invoke (this :f_highScoreUtil) :jm_submit this)))

(set jproto (table/setproto @{:java-type "HighScoreTextBox" :java-interfaces [] :jm_initCommands jm_initCommands :types_jm_initCommands_1 ["Any" "CommandListener" ]  :jm_initCommands_1 jm_initCommands :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_update jm_update :jm_update_0 jm_update :jm_paint jm_paint :types_jm_paint_1 ["Any" "Graphics" ]  :jm_paint_1 jm_paint :jm_saveHighScore jm_saveHighScore :jm_saveHighScore_0 jm_saveHighScore :jm_submit jm_submit :jm_submit_0 jm_submit} CustomTextBox/jproto))



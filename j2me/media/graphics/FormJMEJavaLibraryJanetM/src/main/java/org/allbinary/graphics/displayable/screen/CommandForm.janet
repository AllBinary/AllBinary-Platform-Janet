# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.graphics.displayable.screen

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../../javax/microedition/lcdui/Form :as Form)
(defn- NullCommandListener/jstatic_NULL_COMMAND_LISTENER [& args] (JR/call jfile "../../../../../javax/microedition/lcdui/NullCommandListener" "jstatic_NULL_COMMAND_LISTENER" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- StdUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/StdUtil" "jm_getInstance" args))
(defn- ScreenRepaintProcessorFactory/jm_getInstance [& args] (JR/call jfile "./ScreenRepaintProcessorFactory" "jm_getInstance" args))

# Java class CommandForm
(var jproto nil)
(var jcell_NULL_COMMAND_FORM :jnone)
(var jstatic_NULL_COMMAND_FORM nil)
(var jsetstatic_NULL_COMMAND_FORM nil)
(var jnew_4 nil)
(var jm_getNullCommandForm nil)
(var jm_initCommands nil)
(var jm_open nil)
(var jm_close nil)
(var jm_update nil)
(var jm_getSourceId nil)
(var jm_addCommand nil)
(var jm_removeAllCommands nil)

(set jstatic_NULL_COMMAND_FORM (fn jstatic_NULL_COMMAND_FORM []
  (when (= jcell_NULL_COMMAND_FORM :jnone) (set jcell_NULL_COMMAND_FORM ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_NULL_COMMAND_FORM))
(set jsetstatic_NULL_COMMAND_FORM (fn jsetstatic_NULL_COMMAND_FORM [value] (set jcell_NULL_COMMAND_FORM value)))

    
(set jm_getNullCommandForm (fn jm_getNullCommandForm []
        (if (= (jstatic_NULL_COMMAND_FORM) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_NULL_COMMAND_FORM (jnew_4 (NullCommandListener/jstatic_NULL_COMMAND_LISTENER) ((StringUtil/jm_getInstance) :f_EMPTY_STRING) ((BasicColorFactory/jm_getInstance) :f_BLACK) ((BasicColorFactory/jm_getInstance) :f_WHITE)))))
        (jstatic_NULL_COMMAND_FORM)))
    
(set jnew_4 (fn jnew_4 [_commandListener _formTitle _backgrounBasicColor _foregroundBasicColor]
    (var this (JR/constructorTable @{:jclass "CommandForm" :jname "org.allbinary.graphics.displayable.screen.CommandForm" :f_logUtil nil :f_commonStrings nil :f_repaintProcessor nil :f_commandStack nil} jproto))
        (JR/initReceiver this Form/jproto Form/jnew_1 _formTitle)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_repaintProcessor (JR/invoke (ScreenRepaintProcessorFactory/jm_getInstance) :jm_create this))
    
        (set (this :f_commandStack) (JR/invoke (StdUtil/jm_getInstance) :jm_createStack))
        (try
            (do
            (JR/invoke (this :f_repaintProcessor) :jm_process))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
    this))
    
(set jm_initCommands (fn jm_initCommands [this _cmdListener]
    nil))
    
(set jm_open (fn jm_open [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this "open")))
    
(set jm_close (fn jm_close [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CLOSE))))
    
(set jm_update (fn jm_update [this]
        (JR/invoke (this :f_repaintProcessor) :jm_process)))
    
(set jm_getSourceId (fn jm_getSourceId [this]
        0))
    
(set jm_addCommand (fn jm_addCommand [this _command]
        (JR/invoke (this :f_commandStack) :jm_push _command)
        (JR/invokeFrom Form/jproto this :jm_addCommand _command)))
    
(set jm_removeAllCommands (fn jm_removeAllCommands [this]
        (var _size (JR/invoke (this :f_commandStack) :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (JR/invokeFrom Form/jproto this :jm_removeCommand (JR/invoke (this :f_commandStack) :jm_pop)))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto (table/setproto @{:java-type "CommandForm" :java-interfaces ["MyCommandInterface" "MenuListener" ] :jm_initCommands jm_initCommands :types_jm_initCommands_1 ["Any" "CommandListener" ]  :jm_initCommands_1 jm_initCommands :jm_open jm_open :jm_open_0 jm_open :jm_close jm_close :jm_close_0 jm_close :jm_update jm_update :jm_update_0 jm_update :jm_getSourceId jm_getSourceId :jm_getSourceId_0 jm_getSourceId :jm_addCommand jm_addCommand :types_jm_addCommand_1 ["Any" "Command" ]  :jm_addCommand_1 jm_addCommand :jm_removeAllCommands jm_removeAllCommands :jm_removeAllCommands_0 jm_removeAllCommands} Form/jproto))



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
# package org.allbinary.game.paint.help

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameKeyFactory" "jm_getInstance" args))
(defn- PlatformInputMappingFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/PlatformInputMappingFactory" "jm_getInstance" args))
(defn- BasicColorFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/graphics/color/BasicColorFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(import ./HelpPaintable :as HelpPaintable)

# Java class BasicInputMappingHelpPaintable
(var jproto nil)
(var jnew_2 nil)
(var jm_update nil)
(var jm_get nil)

    
(set jnew_2 (fn jnew_2 [_gameInputMappingArray _basicColor]
    (var this (JR/constructorTable @{:jclass "BasicInputMappingHelpPaintable" :jname "org.allbinary.game.paint.help.BasicInputMappingHelpPaintable" :f_gameInputMappingArray nil :f_NONE nil} jproto))
        (JR/initReceiver this HelpPaintable/jproto HelpPaintable/jnew_3 "Help Screen" ((BasicColorFactory/jm_getInstance) :f_BLACK) _basicColor)
    
    (put this :f_NONE ((GameKeyFactory/jm_getInstance) :f_NONE))
        (set (this :f_gameInputMappingArray) _gameInputMappingArray)
        (JR/invoke this :jm_update (this :f_NONE) (this :f_NONE))
    this))
    
(set jm_update (fn jm_update [this _selectedGameKey _selectedInput]
        (var _gameKeyMapping (JR/invoke (PlatformInputMappingFactory/jm_getInstance) :jm_getPersistentInputMappingInstance))
        (var _EQUAL " = ")
        (var _stringMaker (StringMaker/jnew_0))
        (var _size (length (this :f_gameInputMappingArray)))
        (var _keyInfo (array/new-filled _size nil))
        (var _gameInputMapping nil)
        (var _gameKey nil)
        (var _list nil)
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _gameInputMapping ((this :f_gameInputMappingArray) _index))
            (set _gameKey (JR/invoke _gameInputMapping :jm_getGameKey))
            (set _list (JR/invoke (JR/invoke _gameKeyMapping :jm_getInputMapping) :jm_getMappedInput _gameKey))
            (JR/invoke _stringMaker :jm_delete 0 (JR/invoke _stringMaker :jm_length))
            (set (_keyInfo _index) (JR/invoke (JR/invoke (JR/invoke (JR/invoke _stringMaker :jm_append (JR/invoke _gameInputMapping :jm_getName)) :jm_append _EQUAL) :jm_append (JR/invoke this :jm_get _list)) :jm_toString)))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invokeFrom HelpPaintable/jproto this :jm_setInputInfoP _keyInfo)))
    
(set jm_get (fn jm_get [this _keyList]
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (var _AND "and ")
        (var _key nil)
        (var _size (JR/invoke _keyList :jm_size))
        (do
            (var _index 0)
            (while (< _index _size)
                (do
            (set _key ((_keyList :f_objectArray) _index))
            (JR/invoke _stringBuffer :jm_append (JR/invoke _key :jm_getName))
            (if (< (JR/i32 (+ _index 1)) (JR/invoke _keyList :jm_size))
                (do
                (if (= (JR/invoke _keyList :jm_size) 2)
                    (do
                    (JR/invoke (JR/invoke _stringBuffer :jm_append (_commonSeps :f_SPACE)) :jm_append _AND))
                    (do
                    (if (= (JR/i32 (+ _index 2)) (JR/invoke _keyList :jm_size))
                        (do
                        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_COMMA_SEP))
                        (JR/invoke _stringBuffer :jm_append _AND))
                        (do
                        (JR/invoke _stringBuffer :jm_append (_commonSeps :f_COMMA_SEP)))))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        (JR/invoke _stringBuffer :jm_toString)))

(set jproto (table/setproto @{:java-type "BasicInputMappingHelpPaintable" :java-interfaces [] :jm_update jm_update :types_jm_update_2 ["Any" "GameKey" "Input" ]  :jm_update_2 jm_update :jm_get jm_get :types_jm_get_1 ["Any" "BasicArrayList" ]  :jm_get_1 jm_get} HelpPaintable/jproto))



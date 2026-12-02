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
# package org.allbinary.game.input.mapping

(import ../../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- GameKeyFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/GameKeyFactory" "jm_getInstance" args))
(defn- InputFactory/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/game/input/InputFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_putOE [& args] (JR/call jfile "../../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_putOE" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- BasicArrayListD/jnew_0 [& args] (JR/call jfile "../../../../../org/allbinary/util/BasicArrayListD" "jnew_0" args))
(import ./InputMapping :as InputMapping)

# Java class InputToGameKeyMapping
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getNullInstance nil)
(var jm_clear nil)
(var jm_removeAll nil)
(var jm_addMapping nil)
(var jm_addAll nil)
(var jm_add nil)
(var jm_remove nil)
(var jm_set nil)
(var jm_getMaxMappable nil)
(var jm_getReverseInstance nil)
(var jm_initGameKey nil)
(var jm_getSmallestCanvasGameKeyCode nil)
(var jm_init nil)
(var jm_getInstanceForCanvas nil)
(var jm_getInstance nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance ((NullUtil/jm_getInstance) :f_NULL_OBJECT)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

    
(set jm_getNullInstance (fn jm_getNullInstance []
        (if (= (jstatic_instance) ((NullUtil/jm_getInstance) :f_NULL_OBJECT))
            (do
            (set jcell_instance (jnew_0))))
        (jstatic_instance)))
    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "InputToGameKeyMapping" :jname "org.allbinary.game.input.mapping.InputToGameKeyMapping" :f_gameKeyFactory nil :f_mappedGameKeys nil :f_platformToGameKeyMapping nil :f_negativePlatformToGameKeyMapping nil} jproto))
    (JR/initReceiver this InputMapping/jproto InputMapping/jnew_0)
    (put this :f_gameKeyFactory (GameKeyFactory/jm_getInstance))
    (put this :f_mappedGameKeys @[((this :f_gameKeyFactory) :f_UP) ((this :f_gameKeyFactory) :f_DOWN) ((this :f_gameKeyFactory) :f_LEFT) ((this :f_gameKeyFactory) :f_RIGHT)])
    (put this :f_platformToGameKeyMapping (array/new-filled ((InputFactory/jm_getInstance) :f_MAX) nil))
    (put this :f_negativePlatformToGameKeyMapping (array/new-filled 0 nil))
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_CONSTRUCTOR))
        (JR/invoke this :jm_clear)
    this))
    
(set jm_clear (fn jm_clear [this]
        (do
            (var _index (JR/i32 (- (length (this :f_platformToGameKeyMapping)) 1)))
            (while (>= _index 0)
                (do
            (set ((this :f_platformToGameKeyMapping) _index) ((this :f_gameKeyFactory) :f_NONE)))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_removeAll (fn jm_removeAll [this]
        (JR/invokeFrom InputMapping/jproto this :jm_removeAll)
        (JR/invoke this :jm_clear)))
    
(set jm_addMapping (fn jm_addMapping [this _inputToGameKeyMapping]
        (do
            (var _index (JR/i32 (- (JR/invoke _inputToGameKeyMapping :jm_getMaxMappable) 1)))
            (while (>= _index 0)
                (do
            (var _input (JR/invoke _inputToGameKeyMapping :jm_getInstance _index))
            (if (not= _input ((this :f_gameKeyFactory) :f_NONE))
                (do
                (JR/invoke this :jm_addAll _input (JR/invoke _inputToGameKeyMapping :jm_getMappedInput _input)))))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_addAll (fn jm_addAll [this _input _list]
        (do
            (var _index (JR/i32 (- (JR/invoke _list :jm_size) 1)))
            (while (>= _index 0)
                (do
            (var _mappedToInput ((_list :f_objectArray) _index))
            (JR/invoke this :jm_add _input _mappedToInput))
                (do (set _index (JR/i32 (- _index 1))))))))
    
(set jm_add (fn jm_add [this _input _mappedToInput]
        (JR/invokeFrom InputMapping/jproto this :jm_add _input _mappedToInput)
        (JR/invoke this :jm_set _input _mappedToInput)))
    
(set jm_remove (fn jm_remove [this _input _mappedToInput]
        (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((CommonLabels/jm_getInstance) :f_START_LABEL)) :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _input)) :jm_append " == ") :jm_append (JR/invoke (StringUtil/jm_getInstance) :jm_toString _mappedToInput)) :jm_toString) this "InputToGameKeyMapping::remove")
        (JR/invokeFrom InputMapping/jproto this :jm_remove _input _mappedToInput)
        (JR/invoke this :jm_set _input ((this :f_gameKeyFactory) :f_NONE))))
    
(set jm_set (fn jm_set [this _input _mappedToInput]
        (var _id (JR/invoke _mappedToInput :jm_getId))
        (if (and (>= _id 0) (< _id (length (this :f_platformToGameKeyMapping))))
            (do
            (set ((this :f_platformToGameKeyMapping) _id) _input)))))
    
(set jm_getMaxMappable (fn jm_getMaxMappable [this]
        (length (this :f_platformToGameKeyMapping))))
    
(set jm_getReverseInstance (fn jm_getReverseInstance [this _id]
        (var _list (BasicArrayListD/jnew_0))
        (var _inputFactory (InputFactory/jm_getInstance))
        (do
            (var _index 0)
            (while (< _index (length (this :f_platformToGameKeyMapping)))
                (do
            (if (= (JR/invoke ((this :f_platformToGameKeyMapping) _index) :jm_getId) _id)
                (do
                (var _input (JR/invoke _inputFactory :jm_getInstanceById _index))
                (if (not (nil? _input))
                    (do
                    (JR/invoke _list :jm_add _input))))))
                (do (set _index (JR/i32 (+ _index 1))))))
        _list))
    
(set jm_initGameKey (fn jm_initGameKey [this _canvas _gameKey]
        (var _key (JR/invoke _canvas :jm_getKeyCode (JR/invoke _gameKey :jm_getId)))
        (if (and (< _key 0) (< (JR/i32 (- _key)) (length (this :f_negativePlatformToGameKeyMapping))))
            (do
            (set ((this :f_negativePlatformToGameKeyMapping) (JR/i32 (- _key))) _gameKey))
            (if (> _key 0)
            (do
            (if (= ((this :f_platformToGameKeyMapping) _key) ((this :f_gameKeyFactory) :f_NONE))
                (do
                (set ((this :f_platformToGameKeyMapping) _key) _gameKey))))
            (do
            (PreLogUtil/jm_putOE (JR/invoke (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append (JR/invoke _gameKey :jm_toString)) :jm_append ((CommonSeps/jm_getInstance) :f_COLON_SEP)) :jm_appendint _key) :jm_toString) this ((this :f_commonStrings) :f_INIT) (JR/newException "Exception")))))))
    
(set jm_getSmallestCanvasGameKeyCode (fn jm_getSmallestCanvasGameKeyCode [this _canvas]
        (var _nextKey 0)
        (var _smallestKey 0)
        (do
            (var _index (length (this :f_mappedGameKeys)))
            (while (>= (set _index (JR/i32 (- _index 1))) 0)
                (do
            (set _nextKey (JR/invoke _canvas :jm_getKeyCode (JR/invoke ((this :f_mappedGameKeys) _index) :jm_getId)))
            (if (< _nextKey _smallestKey)
                (do
                (set _smallestKey _nextKey))))))
        _smallestKey))
    
(set jm_init (fn jm_init [this _canvas]
        (try
            (do
            (var _negativePlatformToGameKeyMapping (array/new-filled 0 nil))
            (var _smallestKey (JR/invoke this :jm_getSmallestCanvasGameKeyCode _canvas))
            (if (< _smallestKey 0)
                (do
                (set _smallestKey (JR/i32 (- _smallestKey 1)))
                (if (< _smallestKey (JR/i32 (- 256)))
                    (do
                    (set _smallestKey (JR/i32 (- 256)))))
                (set _negativePlatformToGameKeyMapping (array/new-filled (JR/i32 (- _smallestKey)) nil))
                (do
                    (var _index (length _negativePlatformToGameKeyMapping))
                    (while (>= (set _index (JR/i32 (- _index 1))) 0)
                        (do
                    (set (_negativePlatformToGameKeyMapping _index) ((this :f_gameKeyFactory) :f_NONE)))))
                (set (this :f_negativePlatformToGameKeyMapping) _negativePlatformToGameKeyMapping)))
            (do
                (var _index (length (this :f_mappedGameKeys)))
                (while (>= (set _index (JR/i32 (- _index 1))) 0)
                    (do
                (JR/invoke this :jm_initGameKey _canvas ((this :f_mappedGameKeys) _index))))))
            ([_t jfiber] (do (unless (and (table? _t) (get _t :jclass)) (propagate _t jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_INIT) _t))))))
    
(set jm_getInstanceForCanvas (fn jm_getInstanceForCanvas [this _canvas _id]
        (if (and (>= _id 0) (< _id (length (this :f_platformToGameKeyMapping))))
            (do
            (break ((this :f_platformToGameKeyMapping) _id)))
            (if (and (< _id 0) (< (JR/i32 (- _id)) (length (this :f_negativePlatformToGameKeyMapping))))
            (do
            (break ((this :f_negativePlatformToGameKeyMapping) (JR/i32 (- _id)))))
            (do
            (break ((this :f_gameKeyFactory) :f_NONE)))))))
    
(set jm_getInstance (fn jm_getInstance [this _id]
        (if (and (>= _id 0) (< _id (length (this :f_platformToGameKeyMapping))))
            (do
            (break ((this :f_platformToGameKeyMapping) _id)))
            (if (and (< _id 0) (< (JR/i32 (- _id)) (length (this :f_negativePlatformToGameKeyMapping))))
            (do
            (break ((this :f_negativePlatformToGameKeyMapping) (JR/i32 (- _id)))))
            (do
            (break ((this :f_gameKeyFactory) :f_NONE)))))))

(set jproto (table/setproto @{:java-type "InputToGameKeyMapping" :java-interfaces [] :jm_clear jm_clear :jm_clear_0 jm_clear :jm_removeAll jm_removeAll :jm_removeAll_0 jm_removeAll :jm_addMapping jm_addMapping :types_jm_addMapping_1 ["Any" "InputToGameKeyMapping" ]  :jm_addMapping_1 jm_addMapping :jm_addAll jm_addAll :types_jm_addAll_2 ["Any" "Input" "BasicArrayList" ]  :jm_addAll_2 jm_addAll :jm_add jm_add :types_jm_add_2 ["Any" "Input" "Input" ]  :jm_add_2 jm_add :jm_remove jm_remove :types_jm_remove_2 ["Any" "Input" "Input" ]  :jm_remove_2 jm_remove :jm_set jm_set :types_jm_set_2 ["Any" "Input" "Input" ]  :jm_set_2 jm_set :jm_getMaxMappable jm_getMaxMappable :jm_getMaxMappable_0 jm_getMaxMappable :jm_getReverseInstance jm_getReverseInstance :jm_getReverseInstance_1 jm_getReverseInstance :jm_initGameKey jm_initGameKey :types_jm_initGameKey_2 ["Any" "Canvas" "GameKey" ]  :jm_initGameKey_2 jm_initGameKey :jm_getSmallestCanvasGameKeyCode jm_getSmallestCanvasGameKeyCode :types_jm_getSmallestCanvasGameKeyCode_1 ["Any" "Canvas" ]  :jm_getSmallestCanvasGameKeyCode_1 jm_getSmallestCanvasGameKeyCode :jm_init jm_init :types_jm_init_1 ["Any" "Canvas" ]  :jm_init_1 jm_init :jm_getInstanceForCanvas jm_getInstanceForCanvas :types_jm_getInstanceForCanvas_2 ["Any" "Canvas" "INT" ]  :jm_getInstanceForCanvas_2 jm_getInstanceForCanvas :jm_getInstance jm_getInstance :jm_getInstance_1 jm_getInstance} InputMapping/jproto))



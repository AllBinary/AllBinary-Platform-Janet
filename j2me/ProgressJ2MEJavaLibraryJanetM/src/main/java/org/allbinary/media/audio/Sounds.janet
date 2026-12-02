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
# package org.allbinary.media.audio

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- SmallIntegerSingletonFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/math/SmallIntegerSingletonFactory" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- CommonLabels/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonLabels" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(import ../../../../java/lang/Integer :as Integer)
(defn- SoundStrings/jm_getInstance [& args] (JR/call jfile "./SoundStrings" "jm_getInstance" args))

# Java class Sounds
(var jproto nil)
(var jnew_1 nil)
(var jm_init nil)
(var jm_stopAll nil)
(var jm_closeAll nil)

    
(set jnew_1 (fn jnew_1 [_soundsFactoryInterface]
    (var this (JR/constructorTable @{:jclass "Sounds" :jname "org.allbinary.media.audio.Sounds" :f_logUtil nil :f_commonStrings nil :f_soundStrings nil :f_soundsFactoryInterface nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    (put this :f_commonStrings (CommonStrings/jm_getInstance))
    (put this :f_soundStrings (SoundStrings/jm_getInstance))
    
        (set (this :f_soundsFactoryInterface) _soundsFactoryInterface)
    this))
    
(set jm_init (fn jm_init [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_commonStrings) :f_INIT))
        (var _commonLabels (CommonLabels/jm_getInstance))
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (JR/invoke (this :f_soundsFactoryInterface) :jm_init)
        (var _soundInterfaceArray (JR/invoke (this :f_soundsFactoryInterface) :jm_getSoundInterfaceArray))
        (var _smallIntegerSingletonFactory (SmallIntegerSingletonFactory/jm_getInstance))
        (var _indexInteger nil)
        (var _indexString nil)
        (var _stringBuffer (StringMaker/jnew_0))
        (do
            (var _i 0)
            (while (< _i (length _soundInterfaceArray))
                (do
            (var _soundInterface (_soundInterfaceArray _i))
            (if (not (nil? _soundInterface))
                (do
                (set _indexInteger (JR/invoke _smallIntegerSingletonFactory :jm_getAt _i))
                (set _indexString (JR/invoke _indexInteger :jm_toString))
                (JR/invoke _stringBuffer :jm_delete 0 (JR/invoke _stringBuffer :jm_length))
                (JR/invoke _stringBuffer :jm_append (_commonLabels :f_INDEX_LABEL))
                (JR/invoke _stringBuffer :jm_append _indexString)
                (JR/invoke _stringBuffer :jm_append ((this :f_soundStrings) :f_SOUND))
                (JR/invoke _stringBuffer :jm_append (JR/invoke (JR/classOf _soundInterface) :jm_getName))
                (JR/invoke (this :f_logUtil) :jm_putF (JR/invoke _stringBuffer :jm_toString) this ((this :f_commonStrings) :f_INIT))
                (JR/invoke _soundInterface :jm_init)
                (JR/invoke _progressCanvas :jm_addNormalPortion 100 (JR/invoke (JR/invoke (JR/invoke (StringMaker/jnew_0) :jm_append ((this :f_soundStrings) :f_INIT_SOUND)) :jm_append _indexString) :jm_toString)))))
                (do (set _i (JR/i32 (+ _i 1))))))
        (JR/invoke (this :f_soundsFactoryInterface) :jm_setInitialized true)
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_END) this ((this :f_commonStrings) :f_INIT))))
    
(set jm_stopAll (fn jm_stopAll [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_soundStrings) :f_STOP_ALL))
        (var _soundInterfaceArray (JR/invoke (this :f_soundsFactoryInterface) :jm_getSoundInterfaceArray))
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (var _player nil)
        (do
            (var _index 0)
            (while (< _index (length _soundInterfaceArray))
                (do
            (if (not (nil? (_soundInterfaceArray _index)))
                (do
                (set _player (JR/invoke (_soundInterfaceArray _index) :jm_getPlayerP))
                (if (not (nil? _player))
                    (do
                    (JR/invoke _player :jm_stop)
                    (JR/invoke _progressCanvas :jm_addPortion 100 ((this :f_soundStrings) :f_STOPPING_SOUND) _index))))))
                (do (set _index (JR/i32 (+ _index 1))))))))
    
(set jm_closeAll (fn jm_closeAll [this]
        (JR/invoke (this :f_logUtil) :jm_putF ((this :f_commonStrings) :f_START) this ((this :f_soundStrings) :f_CLOSE_ALL))
        (var _soundInterfaceArray (JR/invoke (this :f_soundsFactoryInterface) :jm_getSoundInterfaceArray))
        (var _progressCanvas (ProgressCanvasFactory/jm_getInstance))
        (var _player nil)
        (do
            (var _index 0)
            (while (< _index (length _soundInterfaceArray))
                (do
            (if (not (nil? (_soundInterfaceArray _index)))
                (do
                (set _player (JR/invoke (_soundInterfaceArray _index) :jm_getPlayerP))
                (if (not (nil? _player))
                    (do
                    (JR/invoke _player :jm_close)
                    (JR/invoke _progressCanvas :jm_addPortion 100 ((this :f_soundStrings) :f_CLOSING_SOUND) _index))))))
                (do (set _index (JR/i32 (+ _index 1))))))))

(set jproto @{:java-type "Sounds" :java-interfaces [] :jm_init jm_init :jm_init_0 jm_init :jm_stopAll jm_stopAll :jm_stopAll_0 jm_stopAll :jm_closeAll jm_closeAll :jm_closeAll_0 jm_closeAll})



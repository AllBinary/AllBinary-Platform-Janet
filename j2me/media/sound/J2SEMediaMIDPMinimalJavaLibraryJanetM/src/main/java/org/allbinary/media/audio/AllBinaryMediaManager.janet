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
(import ../../../../java/io/BufferedInputStream :as BufferedInputStream)
(import ../../../../java/io/ByteArrayInputStream :as ByteArrayInputStream)
(import ../../../../java/io/IOException :as IOException)
(import ../../../../java/io/InputStream :as InputStream)
(defn- Manager/jstatic_TONE_DEVICE_LOCATOR [& args] (JR/call jfile "../../../../javax/microedition/media/Manager" "jstatic_TONE_DEVICE_LOCATOR" args))
(defn- MediaException/jnew_1 [& args] (JR/call jfile "../../../../javax/microedition/media/MediaException" "jnew_1" args))
(defn- TsUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/TsUtil" "jm_getInstance" args))
(defn- AudioContentTypeDataFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/audio/AudioContentTypeDataFactory" "jm_getInstance" args))
(defn- ResourceUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/data/resource/ResourceUtil" "jm_getInstance" args))
(defn- Features/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/Features" "jm_getInstance" args))
(defn- GameFeatureFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/game/configuration/feature/GameFeatureFactory" "jm_getInstance" args))
(defn- ProgressCanvasFactory/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/graphics/canvas/transition/progress/ProgressCanvasFactory" "jm_getInstance" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- CommonStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonStrings" "jm_getInstance" args))
(defn- Sounds/jnew_1 [& args] (JR/call jfile "./Sounds" "jnew_1" args))
(defn- NoPlayer/jstatic_NO_PLAYER [& args] (JR/call jfile "./NoPlayer" "jstatic_NO_PLAYER" args))
(defn- PCClipWavPlayer/jnew_1 [& args] (JR/call jfile "./PCClipWavPlayer" "jnew_1" args))

#J2SEMediaMIDPMinimalJavaLibrary
# Java class AllBinaryMediaManager
(var jproto nil)
(var jcell_THIS :jnone)
(var jstatic_THIS nil)
(var jsetstatic_THIS nil)
(var jcell_CREATE_PLAYER :jnone)
(var jstatic_CREATE_PLAYER nil)
(var jsetstatic_CREATE_PLAYER nil)
(var jnew_0 nil)
(var jm_isMuted nil)
(var jm_setMuted nil)
(var jm_update nil)
(var jm_init nil)
(var jm_shutdown nil)
(var jm_createPlayer nil)
(var jm_createPlayerFromInputStream nil)
(var jm_playTone nil)
(var jm_isInitialized nil)

(set jstatic_THIS (fn jstatic_THIS []
  (when (= jcell_THIS :jnone) (set jcell_THIS "AllBinaryMediaManagerPC"))
  jcell_THIS))
(set jsetstatic_THIS (fn jsetstatic_THIS [value] (set jcell_THIS value)))

(set jstatic_CREATE_PLAYER (fn jstatic_CREATE_PLAYER []
  (when (= jcell_CREATE_PLAYER :jnone) (set jcell_CREATE_PLAYER "createPlayer"))
  jcell_CREATE_PLAYER))
(set jsetstatic_CREATE_PLAYER (fn jsetstatic_CREATE_PLAYER [value] (set jcell_CREATE_PLAYER value)))

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "AllBinaryMediaManager" :jname "org.allbinary.media.audio.AllBinaryMediaManager"} jproto))
    this))
    
(set jm_isMuted (fn jm_isMuted []
        false))
    
(set jm_setMuted (fn jm_setMuted [_aMuted]
    nil))
    
(set jm_update (fn jm_update []
        true))
    
(set jm_init (fn jm_init [_soundsFactoryInterface]
        (var _logUtil (LogUtil/jm_getInstance))
        (var _commonString (CommonStrings/jm_getInstance))
        (JR/invoke _logUtil :jm_putF (_commonString :f_START) (jstatic_THIS) (_commonString :f_INIT))
        (JR/invoke (ProgressCanvasFactory/jm_getInstance) :jm_addNormalPortion 50 "Media Manager")
        (JR/invoke (Sounds/jnew_1 _soundsFactoryInterface) :jm_init)))
    
(set jm_shutdown (fn jm_shutdown [_soundsFactoryInterface]
        (JR/invoke (Sounds/jnew_1 _soundsFactoryInterface) :jm_stopAll)
        (JR/invoke (Sounds/jnew_1 _soundsFactoryInterface) :jm_closeAll)
        (JR/invoke (TsUtil/jm_getInstance) :jm_gc)))
    
(set jm_createPlayer (fn jm_createPlayer [_resource]
    (label jreturn
        (if (JR/startsWith _resource (Manager/jstatic_TONE_DEVICE_LOCATOR))
            (do
            (return jreturn (jm_createPlayerFromInputStream (ByteArrayInputStream/jnew_1 ((NullUtil/jm_getInstance) :f_NULL_BYTE_ARRAY)) (JR/invoke ((AudioContentTypeDataFactory/jm_getInstance) :f_MIME_AUDIO_TONE) :jm_getName))))
            (if (JR/invoke (Features/jm_getInstance) :jm_isFeature ((GameFeatureFactory/jm_getInstance) :f_SOUND))
            (do
            (try
                (do
                (var _inputStream (JR/invoke (ResourceUtil/jm_getInstance) :jm_getResourceAsStream _resource))
                (var _bufferedInputStream (BufferedInputStream/jnew_1 _inputStream))
                (return jreturn (PCClipWavPlayer/jnew_1 _bufferedInputStream)))
                ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                (var _logUtil (LogUtil/jm_getInstance))
                (var _commonString (CommonStrings/jm_getInstance))
                (JR/invoke _logUtil :jm_put (_commonString :f_EXCEPTION) (jstatic_THIS) (jstatic_CREATE_PLAYER) _e)
                (return jreturn (NoPlayer/jstatic_NO_PLAYER))))))
            (do
            (return jreturn (NoPlayer/jstatic_NO_PLAYER))))))))
    
(set jm_createPlayerFromInputStream (fn jm_createPlayerFromInputStream [_stream _type]
        (error (MediaException/jnew_1 "No Impl"))))
    
(set jm_playTone (fn jm_playTone [_frequency _time _volume]
        (error (MediaException/jnew_1 "No Impl"))))
    
(set jm_isInitialized (fn jm_isInitialized []
        true))

(set jproto @{:java-type "AllBinaryMediaManager" :java-interfaces [] })



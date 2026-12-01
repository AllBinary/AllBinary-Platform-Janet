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
(defn- ARunnable/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/thread/ARunnable" "jnew_0" args))
(import ../../../../java/io/ByteArrayInputStream :as ByteArrayInputStream)
(import ../../../../java/io/InputStream :as InputStream)
(defn- PlayerListener/jstatic_END_OF_MEDIA [& args] (JR/call jfile "../../../../javax/microedition/media/PlayerListener" "jstatic_END_OF_MEDIA" args))
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_putOE [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_putOE" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- MusicThreadPool/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/thread/MusicThreadPool" "jm_getInstance" args))
(import ./BasicPlayer :as BasicPlayer)
(defn- NullAudioFormat/jstatic_NULL_AUDIO_FORMAT [& args] (JR/call jfile "./NullAudioFormat" "jstatic_NULL_AUDIO_FORMAT" args))
(defn- NullClip/jnew_0 [& args] (JR/call jfile "./NullClip" "jnew_0" args))
(defn- NullControl/jnew_0 [& args] (JR/call jfile "./NullControl" "jnew_0" args))

# Java class PCClipWavPlayer
(var jproto nil)
(var jnew_1 nil)
(var jm_close nil)
(var jm_close2 nil)
(var jm_getContentType nil)
(var jm_start nil)
(var jm_start2 nil)
(var jm_create nil)
(var jm_stop nil)
(var jm_stop2 nil)
(var jm_getControl nil)
(var jm_getControls nil)
(var jm_setVolume nil)
(var jm_getVolume nil)
(var jm_setVolumeF nil)
(var jm_getDuration nil)
(var jm_update nil)

    
(set jnew_1 (fn jnew_1 [_inputStream]
    (var this (table/setproto @{:jclass "PCClipWavPlayer" :f_logUtil nil :f_audioInputStream nil :f_clip nil} jproto))
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
    (JR/superInit this (BasicPlayer/jnew_0))
        (var _audioInputStream (AudioInputStream/jnew_3 (ByteArrayInputStream/jnew_1 ((NullUtil/jm_getInstance) :f_NULL_BYTE_ARRAY)) (NullAudioFormat/jstatic_NULL_AUDIO_FORMAT) 0))
        (var _clip (NullClip/jnew_0))
        (try
            (do
            (set _audioInputStream (AudioSystem/jm_getAudioInputStream _inputStream))
            (set _clip (:jm_create this _audioInputStream))
            (if (nil? _clip)
                (do
                (:jm_put (this :f_logUtil) "Clip was null" this ((this :f_commonStrings) :f_CONSTRUCTOR) (JR/newException "Exception"))
                (error (JR/newException "RuntimeException")))))
            ([_e] (do
            (:jm_put (this :f_logUtil) ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (set (this :f_audioInputStream) _audioInputStream)
        (set (this :f_clip) _clip)
    this))
    
(set jm_close (fn jm_close [this]
        (:jm_runTask (MusicThreadPool/jm_getInstance) (ARunnable/jnew_0))))
    
(set jm_close2 (fn jm_close2 [this]
        (:jm_drain (this :f_clip))
        (:jm_flush (this :f_clip))
        (:jm_close (this :f_clip))))
    
(set jm_getContentType (fn jm_getContentType [this]
    (label jreturn
        (return jreturn ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))))
    
(set jm_start (fn jm_start [this]
        (:jm_runTask (MusicThreadPool/jm_getInstance) (ARunnable/jnew_0))))
    
(set jm_start2 (fn jm_start2 [this]
        (:jm_setFramePosition (this :f_clip) 0)
        (:jm_loop (this :f_clip) (:jm_getLoopCount this))
        (:jm_start (this :f_clip))
        ((get BasicPlayer/jproto :jm_start) this)))
    
(set jm_create (fn jm_create [this _audioInputStream]
    (label jreturn
        (var _clip (AudioSystem/jm_getClip))
        (:jm_addLineListener _clip this)
        (:jm_open _clip _audioInputStream)
        (return jreturn _clip))))
    
(set jm_stop (fn jm_stop [this]
        (:jm_runTask (MusicThreadPool/jm_getInstance) (ARunnable/jnew_0))))
    
(set jm_stop2 (fn jm_stop2 [this]
        (:jm_stop (this :f_clip))
        ((get BasicPlayer/jproto :jm_stop) this)))
    
(set jm_getControl (fn jm_getControl [this _controlType]
    (label jreturn
        (return jreturn (NullControl/jnew_0)))))
    
(set jm_getControls (fn jm_getControls [this]
    (label jreturn
        (return jreturn (array/new-filled 0 nil)))))
    
(set jm_setVolume (fn jm_setVolume [this _leftVolume _rightVolume]
        (:jm_setVolumeF this (/ _leftVolume 100.0))))
    
(set jm_getVolume (fn jm_getVolume [this]
    (label jreturn
        (var _masterGainFloatControl (:jm_getControl (this :f_clip) ((FloatControl/jstatic_Type) :f_MASTER_GAIN)))
        (return jreturn (math/pow 10 (/ (:jm_getValue _masterGainFloatControl) 20))))))
    
(set jm_setVolumeF (fn jm_setVolumeF [this _volume]
        (if (or (< _volume 0) (> _volume 1))
            (do
            (error (JR/newException "IllegalArgumentException" (string "Volume: " (JR/float _volume))))))
        (var _masterGainFloatControl (:jm_getControl (this :f_clip) ((FloatControl/jstatic_Type) :f_MASTER_GAIN)))
        (:jm_setValue _masterGainFloatControl (* 20 (math/log10 _volume)))))
    
(set jm_getDuration (fn jm_getDuration [this]
    (label jreturn
        (return jreturn (JR/idiv (:jm_getMicrosecondLength (this :f_clip)) 1000)))))
    
(set jm_update (fn jm_update [this _event]
        (if (= (:jm_getType _event) ((LineEvent/jstatic_Type) :f_STOP))
            (do
            (var _size (JR/className (this :f_listenersList)))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _listener (JR/className (this :f_listenersList)))
                (:jm_playerUpdate _listener this (PlayerListener/jstatic_END_OF_MEDIA) nil))
                    (do (set _index (JR/i32 (+ _index 1))))))))))

(set jproto (table/setproto @{:jm_close jm_close :jm_close2 jm_close2 :jm_getContentType jm_getContentType :jm_start jm_start :jm_start2 jm_start2 :jm_create jm_create :jm_stop jm_stop :jm_stop2 jm_stop2 :jm_getControl jm_getControl :jm_getControls jm_getControls :jm_setVolume jm_setVolume :jm_getVolume jm_getVolume :jm_setVolumeF jm_setVolumeF :jm_getDuration jm_getDuration :jm_update jm_update} BasicPlayer/jproto))



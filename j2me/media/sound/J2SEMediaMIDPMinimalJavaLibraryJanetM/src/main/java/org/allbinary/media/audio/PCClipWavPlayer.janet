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
(import ../../../../javax/sound/sampled/AudioInputStream :as AudioInputStream)
(import ../../../../javax/sound/sampled/AudioSystem :as AudioSystem)
(import ../../../../javax/sound/sampled/Clip :as Clip)
(import ../../../../javax/sound/sampled/FloatControl :as FloatControl)
(import ../../../../javax/sound/sampled/LineEvent :as LineEvent)
(import ../../../../javax/sound/sampled/LineListener :as LineListener)
(defn- NullUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/NullUtil" "jm_getInstance" args))
(defn- LogUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/LogUtil" "jm_getInstance" args))
(defn- PreLogUtil/jm_putOE [& args] (JR/call jfile "../../../../org/allbinary/logic/communication/log/PreLogUtil" "jm_putOE" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- MusicThreadPool/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/thread/MusicThreadPool" "jm_getInstance" args))
(import ../../../../java/lang/Math :as Math)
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
    (var this (JR/constructorTable @{:jclass "PCClipWavPlayer" :jname "org.allbinary.media.audio.PCClipWavPlayer" :f_logUtil nil :f_audioInputStream nil :f_clip nil} jproto))
    (JR/initReceiver this BasicPlayer/jproto BasicPlayer/jnew_0)
    (put this :f_logUtil (LogUtil/jm_getInstance))
    
    
        (var _audioInputStream (AudioInputStream/jnew_3 (ByteArrayInputStream/jnew_1 ((NullUtil/jm_getInstance) :f_NULL_BYTE_ARRAY)) (NullAudioFormat/jstatic_NULL_AUDIO_FORMAT) 0))
        (var _clip (NullClip/jnew_0))
        (try
            (do
            (set _audioInputStream (AudioSystem/jm_getAudioInputStream _inputStream))
            (set _clip (JR/invoke this :jm_create _audioInputStream))
            (if (nil? _clip)
                (do
                (JR/invoke (this :f_logUtil) :jm_put "Clip was null" this ((this :f_commonStrings) :f_CONSTRUCTOR) (JR/newException "Exception"))
                (error (JR/newException "RuntimeException")))))
            ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
            (JR/invoke (this :f_logUtil) :jm_put ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_CONSTRUCTOR) _e))))
        (set (this :f_audioInputStream) _audioInputStream)
        (set (this :f_clip) _clip)
    this))
    
(set jm_close (fn jm_close [this]
        (JR/invoke (MusicThreadPool/jm_getInstance) :jm_runTask (let [janonymousThis (ARunnable/jnew_0)] (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                (try
                    (do
                    (JR/invoke this :jm_close2))
                    ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                    (PreLogUtil/jm_putOE ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_PROCESS) _e)))))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis))))
    
(set jm_close2 (fn jm_close2 [this]
        (JR/invoke (this :f_clip) :jm_drain)
        (JR/invoke (this :f_clip) :jm_flush)
        (JR/invoke (this :f_clip) :jm_close)))
    
(set jm_getContentType (fn jm_getContentType [this]
        ((StringUtil/jm_getInstance) :f_EMPTY_STRING)))
    
(set jm_start (fn jm_start [this]
        (JR/invoke (MusicThreadPool/jm_getInstance) :jm_runTask (let [janonymousThis (ARunnable/jnew_0)] (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                (try
                    (do
                    (JR/invoke this :jm_start2))
                    ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                    (PreLogUtil/jm_putOE ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_PROCESS) _e)))))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis))))
    
(set jm_start2 (fn jm_start2 [this]
        (JR/invoke (this :f_clip) :jm_setFramePosition 0)
        (JR/invoke (this :f_clip) :jm_loop (JR/invoke this :jm_getLoopCount))
        (JR/invoke (this :f_clip) :jm_start)
        (JR/invokeFrom BasicPlayer/jproto this :jm_start)))
    
(set jm_create (fn jm_create [this _audioInputStream]
        (var _clip (AudioSystem/jm_getClip))
        (JR/invoke _clip :jm_addLineListener this)
        (JR/invoke _clip :jm_open _audioInputStream)
        _clip))
    
(set jm_stop (fn jm_stop [this]
        (JR/invoke (MusicThreadPool/jm_getInstance) :jm_runTask (let [janonymousThis (ARunnable/jnew_0)] (put janonymousThis :jm_run_0 (fn [janonymousThis ]
                (try
                    (do
                    (JR/invoke this :jm_stop2))
                    ([_e jfiber] (do (unless (and (table? _e) (get _e :jclass)) (propagate _e jfiber))
                    (PreLogUtil/jm_putOE ((this :f_commonStrings) :f_EXCEPTION) this ((this :f_commonStrings) :f_PROCESS) _e)))))) (put janonymousThis :jm_run (get janonymousThis :jm_run_0)) janonymousThis))))
    
(set jm_stop2 (fn jm_stop2 [this]
        (JR/invoke (this :f_clip) :jm_stop)
        (JR/invokeFrom BasicPlayer/jproto this :jm_stop)))
    
(set jm_getControl (fn jm_getControl [this _controlType]
        (NullControl/jnew_0)))
    
(set jm_getControls (fn jm_getControls [this]
        (array/new-filled 0 nil)))
    
(set jm_setVolume (fn jm_setVolume [this _leftVolume _rightVolume]
        (JR/invoke this :jm_setVolumeF (/ _leftVolume 100.0))))
    
(set jm_getVolume (fn jm_getVolume [this]
        (var _masterGainFloatControl (JR/invoke (this :f_clip) :jm_getControl ((FloatControl/jstatic_Type) :f_MASTER_GAIN)))
        (math/pow 10 (/ (JR/invoke _masterGainFloatControl :jm_getValue) 20))))
    
(set jm_setVolumeF (fn jm_setVolumeF [this _volume]
        (if (or (< _volume 0) (> _volume 1))
            (do
            (error (JR/newException "IllegalArgumentException" (string "Volume: " (JR/float _volume))))))
        (var _masterGainFloatControl (JR/invoke (this :f_clip) :jm_getControl ((FloatControl/jstatic_Type) :f_MASTER_GAIN)))
        (JR/invoke _masterGainFloatControl :jm_setValue (* 20 (math/log10 _volume)))))
    
(set jm_getDuration (fn jm_getDuration [this]
        (JR/ldiv (JR/invoke (this :f_clip) :jm_getMicrosecondLength) 1000)))
    
(set jm_update (fn jm_update [this _event]
        (if (= (JR/invoke _event :jm_getType) ((LineEvent/jstatic_Type) :f_STOP))
            (do
            (var _size (JR/invoke (this :f_listenersList) :jm_size))
            (do
                (var _index 0)
                (while (< _index _size)
                    (do
                (var _listener (JR/invoke (this :f_listenersList) :jm_get _size))
                (JR/invoke _listener :jm_playerUpdate this (PlayerListener/jstatic_END_OF_MEDIA) nil))
                    (do (set _index (JR/i32 (+ _index 1))))))))))

(set jproto (table/setproto @{:java-type "PCClipWavPlayer" :java-interfaces ["LineListener" ] :jm_close jm_close :jm_close_0 jm_close :jm_close2 jm_close2 :jm_close2_0 jm_close2 :jm_getContentType jm_getContentType :jm_getContentType_0 jm_getContentType :jm_start jm_start :jm_start_0 jm_start :jm_start2 jm_start2 :jm_start2_0 jm_start2 :jm_create jm_create :types_jm_create_1 ["Any" "AudioInputStream" ]  :jm_create_1 jm_create :jm_stop jm_stop :jm_stop_0 jm_stop :jm_stop2 jm_stop2 :jm_stop2_0 jm_stop2 :jm_getControl jm_getControl :types_jm_getControl_1 ["Any" "String" ]  :jm_getControl_1 jm_getControl :jm_getControls jm_getControls :jm_getControls_0 jm_getControls :jm_setVolume jm_setVolume :jm_setVolume_2 jm_setVolume :jm_getVolume jm_getVolume :jm_getVolume_0 jm_getVolume :jm_setVolumeF jm_setVolumeF :jm_setVolumeF_1 jm_setVolumeF :jm_getDuration jm_getDuration :jm_getDuration_0 jm_getDuration :jm_update jm_update :types_jm_update_1 ["Any" "LineEvent" ]  :jm_update_1 jm_update} BasicPlayer/jproto))



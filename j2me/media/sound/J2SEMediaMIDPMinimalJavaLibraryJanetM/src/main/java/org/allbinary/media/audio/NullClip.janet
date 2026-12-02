# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
(import ../../../../java/io/IOException :as IOException)
(import ../../../../javax/sound/sampled/AudioFormat :as AudioFormat)
(import ../../../../javax/sound/sampled/AudioInputStream :as AudioInputStream)
(import ../../../../javax/sound/sampled/BooleanControl :as BooleanControl)
(import ../../../../javax/sound/sampled/Clip :as Clip)
(import ../../../../javax/sound/sampled/Control :as Control)
(import ../../../../javax/sound/sampled/Control/Type :as Type)
(import ../../../../javax/sound/sampled/DataLine/Info :as Info)
(import ../../../../javax/sound/sampled/LineListener :as LineListener)
(import ../../../../javax/sound/sampled/LineUnavailableException :as LineUnavailableException)
(defn- NullJ2SEControl/jnew_1 [& args] (JR/call jfile "./NullJ2SEControl" "jnew_1" args))
(defn- NullAudioFormat/jstatic_NULL_AUDIO_FORMAT [& args] (JR/call jfile "./NullAudioFormat" "jstatic_NULL_AUDIO_FORMAT" args))

# Java class NullClip
(var jproto nil)
(var jcell_NULL_CONTROL :jnone)
(var jstatic_NULL_CONTROL nil)
(var jsetstatic_NULL_CONTROL nil)
(var jnew_0 nil)
(var jm_open_4 nil)
(var jm_open_1 nil)
(var jm_getFrameLength nil)
(var jm_getMicrosecondLength nil)
(var jm_setFramePosition nil)
(var jm_setMicrosecondPosition nil)
(var jm_setLoopPoints nil)
(var jm_loop nil)
(var jm_drain nil)
(var jm_flush nil)
(var jm_start nil)
(var jm_stop nil)
(var jm_isRunning nil)
(var jm_isActive nil)
(var jm_getFormat nil)
(var jm_getBufferSize nil)
(var jm_available nil)
(var jm_getFramePosition nil)
(var jm_getLongFramePosition nil)
(var jm_getMicrosecondPosition nil)
(var jm_getLevel nil)
(var jm_getLineInfo nil)
(var jm_open_0 nil)
(var jm_close nil)
(var jm_isOpen nil)
(var jm_getControls nil)
(var jm_isControlSupported nil)
(var jm_getControl nil)
(var jm_addLineListener nil)
(var jm_removeLineListener nil)

(set jstatic_NULL_CONTROL (fn jstatic_NULL_CONTROL []
  (when (= jcell_NULL_CONTROL :jnone) (set jcell_NULL_CONTROL (NullJ2SEControl/jnew_1 ((BooleanControl/jstatic_Type) :f_MUTE))))
  jcell_NULL_CONTROL))
(set jsetstatic_NULL_CONTROL (fn jsetstatic_NULL_CONTROL [value] (set jcell_NULL_CONTROL value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NullClip" :jname "org.allbinary.media.audio.NullClip"} jproto))
    this))

    
(set jm_open_4 (fn jm_open_4 [this _format _data _offset _bufferSize]
    nil))
    
(set jm_open_1 (fn jm_open_1 [this _stream]
    nil))
    
(set jm_getFrameLength (fn jm_getFrameLength [this]
        0))
    
(set jm_getMicrosecondLength (fn jm_getMicrosecondLength [this]
        0))
    
(set jm_setFramePosition (fn jm_setFramePosition [this _frames]
    nil))
    
(set jm_setMicrosecondPosition (fn jm_setMicrosecondPosition [this _microseconds]
    nil))
    
(set jm_setLoopPoints (fn jm_setLoopPoints [this _start _end]
    nil))
    
(set jm_loop (fn jm_loop [this _count]
    nil))
    
(set jm_drain (fn jm_drain [this]
    nil))
    
(set jm_flush (fn jm_flush [this]
    nil))
    
(set jm_start (fn jm_start [this]
    nil))
    
(set jm_stop (fn jm_stop [this]
    nil))
    
(set jm_isRunning (fn jm_isRunning [this]
        false))
    
(set jm_isActive (fn jm_isActive [this]
        false))
    
(set jm_getFormat (fn jm_getFormat [this]
        (NullAudioFormat/jstatic_NULL_AUDIO_FORMAT)))
    
(set jm_getBufferSize (fn jm_getBufferSize [this]
        0))
    
(set jm_available (fn jm_available [this]
        0))
    
(set jm_getFramePosition (fn jm_getFramePosition [this]
        0))
    
(set jm_getLongFramePosition (fn jm_getLongFramePosition [this]
        0))
    
(set jm_getMicrosecondPosition (fn jm_getMicrosecondPosition [this]
        0))
    
(set jm_getLevel (fn jm_getLevel [this]
        0.0))
    
(set jm_getLineInfo (fn jm_getLineInfo [this]
        (Info/jnew_2 (JR/classOf this) (NullAudioFormat/jstatic_NULL_AUDIO_FORMAT))))
    
(set jm_open_0 (fn jm_open_0 [this]
    nil))
    
(set jm_close (fn jm_close [this]
    nil))
    
(set jm_isOpen (fn jm_isOpen [this]
        false))
    
(set jm_getControls (fn jm_getControls [this]
        (array/new-filled 0 nil)))
    
(set jm_isControlSupported (fn jm_isControlSupported [this _control]
        false))
    
(set jm_getControl (fn jm_getControl [this _control]
        (jstatic_NULL_CONTROL)))
    
(set jm_addLineListener (fn jm_addLineListener [this _listener]
    nil))
    
(set jm_removeLineListener (fn jm_removeLineListener [this _listener]
    nil))

(set jproto @{:java-type "NullClip" :java-interfaces ["Clip" ] :jm_open_4 jm_open_4 :types_jm_open_4 ["Any" "AudioFormat" "[B" "INT" "INT" ]  :jm_open_1 jm_open_1 :types_jm_open_1 ["Any" "AudioInputStream" ]  :jm_getFrameLength jm_getFrameLength :jm_getFrameLength_0 jm_getFrameLength :jm_getMicrosecondLength jm_getMicrosecondLength :jm_getMicrosecondLength_0 jm_getMicrosecondLength :jm_setFramePosition jm_setFramePosition :jm_setFramePosition_1 jm_setFramePosition :jm_setMicrosecondPosition jm_setMicrosecondPosition :jm_setMicrosecondPosition_1 jm_setMicrosecondPosition :jm_setLoopPoints jm_setLoopPoints :jm_setLoopPoints_2 jm_setLoopPoints :jm_loop jm_loop :jm_loop_1 jm_loop :jm_drain jm_drain :jm_drain_0 jm_drain :jm_flush jm_flush :jm_flush_0 jm_flush :jm_start jm_start :jm_start_0 jm_start :jm_stop jm_stop :jm_stop_0 jm_stop :jm_isRunning jm_isRunning :jm_isRunning_0 jm_isRunning :jm_isActive jm_isActive :jm_isActive_0 jm_isActive :jm_getFormat jm_getFormat :jm_getFormat_0 jm_getFormat :jm_getBufferSize jm_getBufferSize :jm_getBufferSize_0 jm_getBufferSize :jm_available jm_available :jm_available_0 jm_available :jm_getFramePosition jm_getFramePosition :jm_getFramePosition_0 jm_getFramePosition :jm_getLongFramePosition jm_getLongFramePosition :jm_getLongFramePosition_0 jm_getLongFramePosition :jm_getMicrosecondPosition jm_getMicrosecondPosition :jm_getMicrosecondPosition_0 jm_getMicrosecondPosition :jm_getLevel jm_getLevel :jm_getLevel_0 jm_getLevel :jm_getLineInfo jm_getLineInfo :jm_getLineInfo_0 jm_getLineInfo :jm_open_0 jm_open_0 :jm_close jm_close :jm_close_0 jm_close :jm_isOpen jm_isOpen :jm_isOpen_0 jm_isOpen :jm_getControls jm_getControls :jm_getControls_0 jm_getControls :jm_isControlSupported jm_isControlSupported :types_jm_isControlSupported_1 ["Any" "Type" ]  :jm_isControlSupported_1 jm_isControlSupported :jm_getControl jm_getControl :types_jm_getControl_1 ["Any" "Type" ]  :jm_getControl_1 jm_getControl :jm_addLineListener jm_addLineListener :types_jm_addLineListener_1 ["Any" "LineListener" ]  :jm_addLineListener_1 jm_addLineListener :jm_removeLineListener jm_removeLineListener :types_jm_removeLineListener_1 ["Any" "LineListener" ]  :jm_removeLineListener_1 jm_removeLineListener})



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
(import ../../../../javax/sound/sampled/AudioFormat :as AudioFormat)

# Java class NullAudioFormat
(var jproto nil)
(var jcell_NULL_AUDIO_FORMAT :jnone)
(var jstatic_NULL_AUDIO_FORMAT nil)
(var jsetstatic_NULL_AUDIO_FORMAT nil)
(var jnew_0 nil)

(set jstatic_NULL_AUDIO_FORMAT (fn jstatic_NULL_AUDIO_FORMAT []
  (when (= jcell_NULL_AUDIO_FORMAT :jnone) (set jcell_NULL_AUDIO_FORMAT (AudioFormat/jnew_7 ((AudioFormat/jstatic_Encoding) :f_PCM_UNSIGNED) 0.0 0 0 0 0.0 false)))
  jcell_NULL_AUDIO_FORMAT))
(set jsetstatic_NULL_AUDIO_FORMAT (fn jsetstatic_NULL_AUDIO_FORMAT [value] (set jcell_NULL_AUDIO_FORMAT value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NullAudioFormat" :jname "org.allbinary.media.audio.NullAudioFormat"} jproto))
    this))


(set jproto @{:java-type "NullAudioFormat" :java-interfaces [] })



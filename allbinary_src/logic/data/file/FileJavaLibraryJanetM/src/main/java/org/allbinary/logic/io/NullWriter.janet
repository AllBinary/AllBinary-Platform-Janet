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
# package org.allbinary.logic.io

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(import ../../../../java/io/IOException :as IOException)
(import ../../../../java/io/Writer :as Writer)

# Java class NullWriter
(var jproto nil)
(var jcell_NULL_WRITER :jnone)
(var jstatic_NULL_WRITER nil)
(var jsetstatic_NULL_WRITER nil)
(var jnew_0 nil)
(var jm_write_1 nil)
(var jm_write_3 nil)
(var jm_write_1 nil)
(var jm_write_3 nil)
(var jm_flush nil)
(var jm_close nil)

(set jstatic_NULL_WRITER (fn jstatic_NULL_WRITER []
  (when (= jcell_NULL_WRITER :jnone) (set jcell_NULL_WRITER (jnew_0)))
  jcell_NULL_WRITER))
(set jsetstatic_NULL_WRITER (fn jsetstatic_NULL_WRITER [value] (set jcell_NULL_WRITER value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "NullWriter" :jname "org.allbinary.logic.io.NullWriter"} jproto))
    (JR/initReceiver this Writer/jproto Writer/jnew_0)
    this))

    
(set jm_write_1 (JR/overload jm_write_1 ["Any" "INT" ] (fn  [this _c]
    nil)))
    
(set jm_write_3 (JR/overload jm_write_3 ["Any" "[C" "INT" "INT" ] (fn  [this _cbuf _off _len]
    nil)))
    
(set jm_write_1 (JR/overload jm_write_1 ["Any" "String" ] (fn  [this _str]
    nil)))
    
(set jm_write_3 (JR/overload jm_write_3 ["Any" "String" "INT" "INT" ] (fn  [this _str _off _len]
    nil)))
    
(set jm_flush (fn jm_flush [this]
    nil))
    
(set jm_close (fn jm_close [this]
    nil))

(set jproto (table/setproto @{:java-type "NullWriter" :java-interfaces [] :jm_write_1 jm_write_1 :jm_write_3 jm_write_3 :jm_write_1 jm_write_1 :jm_write_3 jm_write_3 :jm_flush jm_flush :jm_flush_0 jm_flush :jm_close jm_close :jm_close_0 jm_close} Writer/jproto))



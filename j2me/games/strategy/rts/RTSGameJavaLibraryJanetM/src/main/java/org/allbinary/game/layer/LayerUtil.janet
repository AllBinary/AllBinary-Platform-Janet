# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))
(defn- CommonSeps/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/string/CommonSeps" "jm_getInstance" args))
(defn- StringMaker/jnew_0 [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringMaker" "jnew_0" args))
(defn- StringUtil/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/logic/string/StringUtil" "jm_getInstance" args))
(defn- PositionStrings/jm_getInstance [& args] (JR/call jfile "../../../../org/allbinary/math/PositionStrings" "jm_getInstance" args))

# Java class LayerUtil
(var jproto nil)
(var jcell_HASHTABLE :jnone)
(var jstatic_HASHTABLE nil)
(var jsetstatic_HASHTABLE nil)
(var jnew_0 nil)
(var jm_toString_4 nil)

(set jstatic_HASHTABLE (fn jstatic_HASHTABLE []
  (when (= jcell_HASHTABLE :jnone) (set jcell_HASHTABLE "Hashtable: "))
  jcell_HASHTABLE))
(set jsetstatic_HASHTABLE (fn jsetstatic_HASHTABLE [value] (set jcell_HASHTABLE value)))

(set jnew_0 (fn jnew_0 []
    (var this (table/setproto @{:jclass "LayerUtil"} jproto))
    this))

    
(set jm_toString_4 (fn jm_toString_4 [_hashtable _x _y _z]
    (label jreturn
        (var _commonSeps (CommonSeps/jm_getInstance))
        (var _positionStrings (PositionStrings/jm_getInstance))
        (var _stringBuffer (StringMaker/jnew_0))
        (:jm_append _stringBuffer (jstatic_HASHTABLE))
        (:jm_append _stringBuffer (:jm_toString_1 (StringUtil/jm_getInstance) _hashtable))
        (:jm_append _stringBuffer (_commonSeps :f_SPACE))
        (:jm_append _stringBuffer (_positionStrings :f_X_LABEL))
        (:jm_appendint _stringBuffer _x)
        (:jm_append _stringBuffer (_commonSeps :f_SPACE))
        (:jm_append _stringBuffer (_positionStrings :f_Y_LABEL))
        (:jm_appendint _stringBuffer _y)
        (:jm_append _stringBuffer (_commonSeps :f_SPACE))
        (:jm_append _stringBuffer (_positionStrings :f_Z_LABEL))
        (:jm_appendint _stringBuffer _z)
        (return jreturn (:jm_toString _stringBuffer)))))

(set jproto @{})



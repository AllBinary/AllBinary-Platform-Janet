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
# package org.allbinary.graphics.opengles

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class OpenGLESStrings
(var jproto nil)
(var jnew_0 nil)
(var jm_set nil)
(var jm_initFont nil)
(var jm_update nil)
(var jm_drawChar nil)
(var jm_drawChars nil)
(var jm_drawString nil)
(var jm_drawSubstring nil)
(var jm_charWidth nil)
(var jm_charsWidth nil)
(var jm_stringWidth_1 nil)
(var jm_stringWidth_3 nil)

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLESStrings" :jname "org.allbinary.graphics.opengles.OpenGLESStrings"} jproto))
    this))

    
(set jm_set (fn jm_set [this _gl]
        (error (JR/newException "RuntimeException"))))
    
(set jm_initFont (fn jm_initFont [this _gl _width _height]
        (error (JR/newException "RuntimeException"))))
    
(set jm_update (fn jm_update [this _gl _width _height]
        (error (JR/newException "RuntimeException"))))
    
(set jm_drawChar (fn jm_drawChar [this _gl _graphics _character _x _y _anchor]
        (error (JR/newException "RuntimeException"))))
    
(set jm_drawChars (fn jm_drawChars [this _gl _graphics _data _offset _length _x _y _anchor]
        (error (JR/newException "RuntimeException"))))
    
(set jm_drawString (fn jm_drawString [this _gl _graphics _string _x _y _anchor]
        (error (JR/newException "RuntimeException"))))
    
(set jm_drawSubstring (fn jm_drawSubstring [this _gl _graphics _string _offset _len _x _y _anchor]
        (error (JR/newException "RuntimeException"))))
    
(set jm_charWidth (fn jm_charWidth [this _ch]
        (error (JR/newException "RuntimeException"))))
    
(set jm_charsWidth (fn jm_charsWidth [this _ch _offset _length]
        (error (JR/newException "RuntimeException"))))
    
(set jm_stringWidth_1 (fn jm_stringWidth_1 [this _string]
        (error (JR/newException "RuntimeException"))))
    
(set jm_stringWidth_3 (fn jm_stringWidth_3 [this _string _offset _len]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:java-type "OpenGLESStrings" :java-interfaces [] :jm_set jm_set :types_jm_set_1 ["Any" "GL10" ]  :jm_set_1 jm_set :jm_initFont jm_initFont :types_jm_initFont_3 ["Any" "GL10" "INT" "INT" ]  :jm_initFont_3 jm_initFont :jm_update jm_update :types_jm_update_3 ["Any" "GL10" "INT" "INT" ]  :jm_update_3 jm_update :jm_drawChar jm_drawChar :types_jm_drawChar_6 ["Any" "GL10" "Graphics" "CHAR" "INT" "INT" "INT" ]  :jm_drawChar_6 jm_drawChar :jm_drawChars jm_drawChars :types_jm_drawChars_8 ["Any" "GL10" "Graphics" "[C" "INT" "INT" "INT" "INT" "INT" ]  :jm_drawChars_8 jm_drawChars :jm_drawString jm_drawString :types_jm_drawString_6 ["Any" "GL10" "Graphics" "String" "INT" "INT" "INT" ]  :jm_drawString_6 jm_drawString :jm_drawSubstring jm_drawSubstring :types_jm_drawSubstring_8 ["Any" "GL10" "Graphics" "String" "INT" "INT" "INT" "INT" "INT" ]  :jm_drawSubstring_8 jm_drawSubstring :jm_charWidth jm_charWidth :jm_charWidth_1 jm_charWidth :jm_charsWidth jm_charsWidth :jm_charsWidth_3 jm_charsWidth :jm_stringWidth_1 jm_stringWidth_1 :types_jm_stringWidth_1 ["Any" "String" ]  :jm_stringWidth_3 jm_stringWidth_3 :types_jm_stringWidth_3 ["Any" "String" "INT" "INT" ] })



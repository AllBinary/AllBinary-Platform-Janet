# Generated Code Do Not Modify
# package org.allbinary.media.image

(import ../../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Shares image operations between the SWT and OpenGL implementations. 
# Java class SwtOpenGLESImageBridge
(var jproto nil)
(var jnew_0 nil)
(var jm_addImage nil)
(var jm_isCustomScaling nil)
(var jm_getOpenGLESImage nil)
(var jm_getBitmapImage nil)
(var jm_asImage nil)

    
(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "SwtOpenGLESImageBridge" :jname "org.allbinary.media.image.SwtOpenGLESImageBridge"} jproto))
    this))
    
(set jm_addImage (fn jm_addImage [_util _image]
        (JR/invoke _util :jm_addImage _image)))
    
(set jm_isCustomScaling (fn jm_isCustomScaling [_util _image]
        (JR/invoke _util :jm_isCustomScaling _image)))
    
(set jm_getOpenGLESImage (fn jm_getOpenGLESImage [_image]
        _image))
    
(set jm_getBitmapImage (fn jm_getBitmapImage [_image]
        (JR/invoke (_image :f_openGLBitmap) :jm_getImage)))
    
(set jm_asImage (fn jm_asImage [_image]
        _image))

(set jproto @{:java-type "SwtOpenGLESImageBridge" :java-interfaces [] })



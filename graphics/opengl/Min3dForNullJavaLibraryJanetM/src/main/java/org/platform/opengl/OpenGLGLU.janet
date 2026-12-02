# Generated Code Do Not Modify
# package org.platform.opengl

(import ../../../allbinary_java :as JR)
(def- jfile (dyn :current-file))

# Java class OpenGLGLU
(var jproto nil)
(var jcell_instance :jnone)
(var jstatic_instance nil)
(var jsetstatic_instance nil)
(var jnew_0 nil)
(var jm_getInstance nil)
(var jm_gluLookAt nil)
(var jm_gluProject nil)
(var jm_gluUnProject nil)
(var jm_glFrustumf nil)

(set jstatic_instance (fn jstatic_instance []
  (when (= jcell_instance :jnone) (set jcell_instance (jnew_0)))
  jcell_instance))
(set jsetstatic_instance (fn jsetstatic_instance [value] (set jcell_instance value)))

(set jnew_0 (fn jnew_0 []
    (var this (JR/constructorTable @{:jclass "OpenGLGLU" :jname "org.platform.opengl.OpenGLGLU"} jproto))
    this))

    
(set jm_getInstance (fn jm_getInstance []
        (jstatic_instance)))
    
(set jm_gluLookAt (fn jm_gluLookAt [this _gl _eyeX _eyeY _eyeZ _centerX _centerY _centerZ _upX _upY _upZ]
        (error (JR/newException "RuntimeException"))))
    
(set jm_gluProject (fn jm_gluProject [this _gl _objX _objY _objZ _model _modelOffset _project _projectOffset _view _viewOffset _win _winOffset]
        (error (JR/newException "RuntimeException"))))
    
(set jm_gluUnProject (fn jm_gluUnProject [this _gl _winX _winY _winZ _model _modelOffset _project _projectOffset _view _viewOffset _obj _objOffset]
        (error (JR/newException "RuntimeException"))))
    
(set jm_glFrustumf (fn jm_glFrustumf [this _gl _lt _rt _btm _top _zNear _zFar]
        (error (JR/newException "RuntimeException"))))

(set jproto @{:java-type "OpenGLGLU" :java-interfaces [] :jm_gluLookAt jm_gluLookAt :types_jm_gluLookAt_10 ["Any" "GL10" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" ]  :jm_gluLookAt_10 jm_gluLookAt :jm_gluProject jm_gluProject :types_jm_gluProject_12 ["Any" "GL10" "FLOAT" "FLOAT" "FLOAT" "[F" "INT" "[F" "INT" "[I" "INT" "[F" "INT" ]  :jm_gluProject_12 jm_gluProject :jm_gluUnProject jm_gluUnProject :types_jm_gluUnProject_12 ["Any" "GL10" "FLOAT" "FLOAT" "FLOAT" "[F" "INT" "[F" "INT" "[I" "INT" "[F" "INT" ]  :jm_gluUnProject_12 jm_gluUnProject :jm_glFrustumf jm_glFrustumf :types_jm_glFrustumf_7 ["Any" "GL10" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" "FLOAT" ]  :jm_glFrustumf_7 jm_glFrustumf})



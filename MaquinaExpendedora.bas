Attribute VB_Name = "MaquinaExpendedora"
' =====================================================================
'  MINI MAQUINA EXPENDEDORA - Caja 300 (ancho) x 300 (fondo) x 400 (alto) mm
'  Macro para SolidWorks. Crea una pieza multicuerpo (un cuerpo por tabla).
'
'  Ejes:  X = ancho (0 = lado izquierdo visto de frente)
'         Y = alto  (0 = piso)
'         Z = fondo (0 = parte trasera, 300 = frente)
'
'  Zona izquierda (snacks): 2 columnas x 3 filas + bandeja de recogida abajo
'                           A1, A2 = espirales reales con motor (fila de arriba)
'                           B1, B2, C1, C2 = simuladas con LED
'                           150 mm libres al frente + rampa de acrilico para la caida
'  Zona derecha (bebidas):  LCD, teclado 4x4, monedas 500/1000,
'                           nicho del vaso con boquilla de la electrovalvula
'
'  Uso: Herramientas > Macro > Nueva (guardar .swp), en el editor VBA:
'       Archivo > Importar archivo... (este .bas), y ejecutar "main".
' =====================================================================
Option Explicit

Dim swApp As Object
Dim Part As Object

' ===== PARAMETROS GENERALES (mm) =====
Const W As Double = 300        ' ancho
Const D As Double = 300        ' fondo
Const H As Double = 400        ' alto
Const T As Double = 6          ' espesor MDF
Const TA As Double = 3         ' espesor acrilico frontal

' ===== DISTRIBUCION =====
Const XDIV As Double = 176     ' divisor entre zonas (zona snacks = 170 mm utiles, zona bebidas = 112 mm)
Const ZREP As Double = 144     ' fondo de repisas: deja 150 mm libres al frente (zona de caida)
Const XCOL As Double = 88      ' divisor de columnas de snacks (2 columnas de ~82 mm)
Const YNICHO As Double = 150   ' techo del nicho del vaso
Const XCEN As Double = 238     ' eje central de la zona de bebidas

Sub main()
    Set swApp = Application.SldWorks

    Dim tpl As String
    tpl = swApp.GetUserPreferenceStringValue(8)   ' plantilla de pieza por defecto
    If tpl = "" Then
        MsgBox "No encontre la plantilla de pieza por defecto (Opciones > Ubicaciones de archivos)."
        Exit Sub
    End If

    Set Part = swApp.NewDocument(tpl, 0, 0, 0)
    If Part Is Nothing Then
        MsgBox "No se pudo crear la pieza."
        Exit Sub
    End If

    Part.SketchManager.AddToDB = True
    Part.SketchManager.DisplayWhenAdded = False

    ' ---------------- CARCASA ----------------
    Call BeginTop:TRect 0, 0, W, D: Extrude 0, T, "Base"
    Call BeginTop:TRect 0, 0, W, D: TCirc XCEN, 100, 8: Extrude H - T, T, "Tapa"              ' agujero para manguera/botella
    Call BeginTop:TRect 0, 0, T, D: Extrude T, H - 2 * T, "Lateral_Izq"
    Call BeginTop:TRect W - T, 0, W, D: Extrude T, H - 2 * T, "Lateral_Der"
    ' Trasera: cable de poder, ejes de motor de A1/A2 (motor por fuera) y LEDs de B1, B2, C1, C2
    BeginFront
    FRect T, T, W - T, H - T
    FCirc 250, 40, 8                  ' cable de poder
    FCirc 47, 335, 6: FCirc 135, 335, 6     ' ejes motores espirales A1, A2
    FCirc 47, 280, 2.5: FCirc 135, 280, 2.5 ' LEDs B1, B2 (5 mm)
    FCirc 47, 186, 2.5: FCirc 135, 186, 2.5 ' LEDs C1, C2 (5 mm)
    Extrude 0, T, "Trasera"

    ' ---------------- DIVISOR ENTRE ZONAS ----------------
    Call BeginTop:TRect XDIV, T, XDIV + T, D - T: Extrude T, H - 2 * T, "Divisor_Zonas"

    ' ---------------- ZONA SNACKS (2 x 3) ----------------
    ' Repisas (la primera es el techo de la bandeja de recogida, 10 cm)
    Call BeginTop:TRect T, T, XDIV, ZREP: Extrude 106, T, "Repisa_1"
    Call BeginTop:TRect T, T, XDIV, ZREP: Extrude 200, T, "Repisa_2"
    Call BeginTop:TRect T, T, XDIV, ZREP: Extrude 294, T, "Repisa_3"
    ' Divisores de columna (uno por fila)
    Call BeginTop:TRect XCOL, T, XCOL + T, ZREP: Extrude 112, 88, "Div_Col_F1"
    Call BeginTop:TRect XCOL, T, XCOL + T, ZREP: Extrude 206, 88, "Div_Col_F2"
    Call BeginTop:TRect XCOL, T, XCOL + T, ZREP: Extrude 300, 94, "Div_Col_F3"

    ' ---------------- ZONA BEBIDAS ----------------
    ' Techo del nicho con agujero para la boquilla de la electrovalvula
    Call BeginTop:TRect XDIV + T, T, W - T, D - T: TCirc XCEN, 230, 6: Extrude YNICHO, T, "Techo_Nicho"
    ' Pared trasera del nicho (detras queda el compartimento para Arduino y fuente)
    Call BeginTop:TRect XDIV + T, 150, W - T, 156: Extrude T, YNICHO - T, "Fondo_Nicho"
    ' Escurridor bajo el vaso
    Call BeginTop:TRect 200, 160, 276, D - T: Extrude T, 8, "Escurridor"

    ' ---------------- FRENTE CON PERFORACIONES ----------------
    BeginFront
    FRect T, T, W - T, H - T          ' contorno
    FRect 12, 115, 170, 388           ' ventana de snacks (va el acrilico)
    FRect 25, 25, 157, 92             ' boca de la bandeja de recogida
    FRect 202, 352, 274, 377          ' ventana LCD 16x2
    FRect 226, 270, 250, 275          ' ranura para el cable del teclado 4x4 (membrana)
    FRect 223, 235, 253, 239          ' ranura moneda $500
    FRect 223, 215, 253, 219          ' ranura moneda $1000
    FRect 198, 20, 278, 140           ' nicho del vaso
    Extrude D - T, T, "Frente"

    ' Acrilico detras de la ventana de snacks
    Call BeginFront:FRect 8, 110, 174, 392: Extrude D - T - TA, TA, "Acrilico"

    ' Rampa de acrilico inclinada en la zona de caida: recibe el producto y lo lleva a la boca
    ' (perfil en la Vista lateral (z, y), extruido a lo ancho de la zona de snacks)
    BeginRight
    RLine ZREP, 90, D - T - TA, 28
    RLine D - T - TA, 28, D - T - TA, 28 + TA
    RLine D - T - TA, 28 + TA, ZREP, 90 + TA
    RLine ZREP, 90 + TA, ZREP, 90
    Extrude T, XDIV - T, "Rampa_Acrilico"

    ' Tapa abatible de acrilico en la boca de recogida (para que el producto no salga disparado)
    Call BeginFront:FRect 22, 22, 160, 95: Extrude D - T - TA, TA, "Tapa_Abatible"

    Part.ClearSelection2 True
    Part.EditRebuild3
    Part.ShowNamedView2 "", 7          ' isometrica
    Part.ViewZoomtofit2
    MsgBox "Listo: caja de la maquina expendedora creada (" & W & " x " & D & " x " & H & " mm)."
End Sub

' ===================== AYUDANTES =====================

Sub BeginTop()
    StartSketch 2      ' Planta / Top Plane
End Sub

Sub BeginFront()
    StartSketch 1      ' Alzado / Front Plane
End Sub

Sub BeginRight()
    StartSketch 3      ' Vista lateral / Right Plane
End Sub

' Linea en la Vista lateral: (z, y) en mm. En ese plano el eje x del croquis = -Z.
Sub RLine(ByVal z1 As Double, ByVal y1 As Double, ByVal z2 As Double, ByVal y2 As Double)
    Part.SketchManager.CreateLine -z1 / 1000#, y1 / 1000#, 0#, -z2 / 1000#, y2 / 1000#, 0#
End Sub

Sub StartSketch(ByVal idx As Integer)
    Part.ClearSelection2 True
    GetPlane(idx).Select2 False, 0
    Part.SketchManager.InsertSketch True
End Sub

' Devuelve el plano de referencia N (1 = Alzado, 2 = Planta, 3 = Vista lateral),
' sin depender del idioma de SolidWorks.
Function GetPlane(ByVal idx As Integer) As Object
    Dim f As Object, n As Integer
    Set f = Part.FirstFeature
    Do While Not f Is Nothing
        If f.GetTypeName2 = "RefPlane" Then
            n = n + 1
            If n = idx Then
                Set GetPlane = f
                Exit Function
            End If
        End If
        Set f = f.GetNextFeature
    Loop
End Function

' Rectangulo en la Planta: (x, z) en mm. z = 0 atras, z = D al frente.
Sub TRect(ByVal x1 As Double, ByVal z1 As Double, ByVal x2 As Double, ByVal z2 As Double)
    Part.SketchManager.CreateCornerRectangle x1 / 1000#, -z1 / 1000#, 0#, x2 / 1000#, -z2 / 1000#, 0#
End Sub

Sub TCirc(ByVal x As Double, ByVal z As Double, ByVal r As Double)
    Part.SketchManager.CreateCircleByRadius x / 1000#, -z / 1000#, 0#, r / 1000#
End Sub

' Rectangulo en el Alzado: (x, y) en mm.
Sub FRect(ByVal x1 As Double, ByVal y1 As Double, ByVal x2 As Double, ByVal y2 As Double)
    Part.SketchManager.CreateCornerRectangle x1 / 1000#, y1 / 1000#, 0#, x2 / 1000#, y2 / 1000#, 0#
End Sub

Sub FCirc(ByVal x As Double, ByVal y As Double, ByVal r As Double)
    Part.SketchManager.CreateCircleByRadius x / 1000#, y / 1000#, 0#, r / 1000#
End Sub

' Cierra el croquis activo y lo extruye "depth" mm, empezando a "offs" mm del plano.
' Cada extrusion es un cuerpo nuevo (no fusiona).
Sub Extrude(ByVal offs As Double, ByVal depth As Double, ByVal nombre As String)
    Dim sk As Object, feat As Object, t0 As Long

    Part.SketchManager.InsertSketch True
    Part.ClearSelection2 True
    Set sk = Part.FeatureByPositionReverse(0)
    sk.Select2 False, 0

    If offs = 0 Then t0 = 0 Else t0 = 3    ' 3 = swStartOffset

    Set feat = Part.FeatureManager.FeatureExtrusion3(True, False, False, 0, 0, _
        depth / 1000#, 0#, False, False, False, False, 0#, 0#, _
        False, False, False, False, False, True, True, _
        t0, offs / 1000#, False)

    If feat Is Nothing Then
        MsgBox "Fallo la extrusion: " & nombre
    Else
        feat.Name = nombre
    End If
    Part.ClearSelection2 True
End Sub

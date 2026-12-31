'# MWS Version: Version 2025.0 - Aug 30 2024 - ACIS 34.0.1 -

'# length = mm
'# frequency = GHz
'# time = ns
'# frequency range: fmin = 0.12 fmax = 0.48
'# created = '[VERSION]2025.0|34.0.1|20240830[/VERSION]


'@ Build_Corrugated_SlowWave_CrossYagi

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
With Units
    .Geometry "mm"
    .Frequency "GHz"
    .Time "ns"
End With
Solver.FrequencyRange "0.12", "0.48"
With Boundary
    .Xmin "expanded open"
    .Xmax "expanded open"
    .Ymin "expanded open"
    .Ymax "expanded open"
    .Zmin "expanded open"
    .Zmax "expanded open"
End With


With Material
    .Reset
    .Name "FR4_lossy"
    .Folder ""
    .Type "Normal"
    .Epsilon "4.3"
    .Mu "1.0"
    .TanD "0.025"
    .TanDFreq "0.435"
    .TanDGiven "True"
    .TanDModel "ConstTanD"
    .Colour "0.2", "0.65", "0.3"
    .Create
End With
With Material
    .Reset
    .Name "Copper_annealed"
    .Folder ""
    .Type "Lossy metal"
    .Sigma "5.8e7"
    .Mu "1.0"
    .Colour "0.95", "0.65", "0.15"
    .Create
End With


With Brick
    .Reset
    .Name "Boom_H"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "-25", "970"
    .Yrange "-20", "20"
    .Zrange "-1.6", "0"
    .Create
End With


With Brick
    .Reset
    .Name "Boom_V"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "240", "950"
    .Yrange "-0.8", "0.8"
    .Zrange "-20", "20"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:Boom_V"


With Brick
    .Reset
    .Name "R_2m_FR4"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "-23.0", "23.0"
    .Yrange "-399.0", "399.0"
    .Zrange "-1.6", "0"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:R_2m_FR4"


With Brick
    .Reset
    .Name "DE_2m_FR4"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "367.0", "413.0"
    .Yrange "-373.0", "373.0"
    .Zrange "-1.6", "0"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:DE_2m_FR4"


With Brick
    .Reset
    .Name "D1_2m_FR4"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "842.0", "888.0"
    .Yrange "-352.0", "352.0"
    .Zrange "-1.6", "0"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:D1_2m_FR4"


With Brick
    .Reset
    .Name "R_70cm_FR4"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "250.5", "269.5"
    .Yrange "-0.8", "0.8"
    .Zrange "-144.5", "144.5"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:R_70cm_FR4"


With Brick
    .Reset
    .Name "DE_70cm_FR4"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "425.5", "444.5"
    .Yrange "-0.8", "0.8"
    .Zrange "-133.5", "133.5"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:DE_70cm_FR4"


With Brick
    .Reset
    .Name "D1_70cm_FR4"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "490.5", "509.5"
    .Yrange "-0.8", "0.8"
    .Zrange "-123.0", "123.0"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:D1_70cm_FR4"


With Brick
    .Reset
    .Name "D2_70cm_FR4"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "605.5", "624.5"
    .Yrange "-0.8", "0.8"
    .Zrange "-120.0", "120.0"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:D2_70cm_FR4"


With Brick
    .Reset
    .Name "D3_70cm_FR4"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "745.5", "764.5"
    .Yrange "-0.8", "0.8"
    .Zrange "-117.0", "117.0"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:D3_70cm_FR4"


With Brick
    .Reset
    .Name "D4_70cm_FR4"
    .Component "FR4_PCB"
    .Material "FR4_lossy"
    .Xrange "910.5", "929.5"
    .Yrange "-0.8", "0.8"
    .Zrange "-114.0", "114.0"
    .Create
End With

Solid.Add "FR4_PCB:Boom_H", "FR4_PCB:D4_70cm_FR4"


With Brick
    .Reset
    .Name "R_2m_Cu"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-3.0", "3.0"
    .Yrange "-397.0", "397.0"
    .Zrange "0", "0.035"
    .Create
End With


With Brick
    .Reset
    .Name "R_2m_T68"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-387.0", "-381.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T68"


With Brick
    .Reset
    .Name "R_2m_T69"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-375.0", "-369.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T69"


With Brick
    .Reset
    .Name "R_2m_T70"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-363.0", "-357.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T70"


With Brick
    .Reset
    .Name "R_2m_T71"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-351.0", "-345.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T71"


With Brick
    .Reset
    .Name "R_2m_T72"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-339.0", "-333.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T72"


With Brick
    .Reset
    .Name "R_2m_T73"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-327.0", "-321.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T73"


With Brick
    .Reset
    .Name "R_2m_T74"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-315.0", "-309.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T74"


With Brick
    .Reset
    .Name "R_2m_T75"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-303.0", "-297.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T75"


With Brick
    .Reset
    .Name "R_2m_T76"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-291.0", "-285.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T76"


With Brick
    .Reset
    .Name "R_2m_T77"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-279.0", "-273.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T77"


With Brick
    .Reset
    .Name "R_2m_T78"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-267.0", "-261.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T78"


With Brick
    .Reset
    .Name "R_2m_T79"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-255.0", "-249.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T79"


With Brick
    .Reset
    .Name "R_2m_T80"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-243.0", "-237.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T80"


With Brick
    .Reset
    .Name "R_2m_T81"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-231.0", "-225.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T81"


With Brick
    .Reset
    .Name "R_2m_T82"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-219.0", "-213.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T82"


With Brick
    .Reset
    .Name "R_2m_T83"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-207.0", "-201.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T83"


With Brick
    .Reset
    .Name "R_2m_T84"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-195.0", "-189.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T84"


With Brick
    .Reset
    .Name "R_2m_T85"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-183.0", "-177.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T85"


With Brick
    .Reset
    .Name "R_2m_T86"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-171.0", "-165.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T86"


With Brick
    .Reset
    .Name "R_2m_T87"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-159.0", "-153.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T87"


With Brick
    .Reset
    .Name "R_2m_T88"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-147.0", "-141.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T88"


With Brick
    .Reset
    .Name "R_2m_T89"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-135.0", "-129.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T89"


With Brick
    .Reset
    .Name "R_2m_T90"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-123.0", "-117.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T90"


With Brick
    .Reset
    .Name "R_2m_T91"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-111.0", "-105.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T91"


With Brick
    .Reset
    .Name "R_2m_T92"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-99.0", "-93.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T92"


With Brick
    .Reset
    .Name "R_2m_T93"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-87.0", "-81.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T93"


With Brick
    .Reset
    .Name "R_2m_T94"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-75.0", "-69.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T94"


With Brick
    .Reset
    .Name "R_2m_T95"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-63.0", "-57.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T95"


With Brick
    .Reset
    .Name "R_2m_T96"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-51.0", "-45.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T96"


With Brick
    .Reset
    .Name "R_2m_T97"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-39.0", "-33.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T97"


With Brick
    .Reset
    .Name "R_2m_T98"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-27.0", "-21.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T98"


With Brick
    .Reset
    .Name "R_2m_T99"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-15.0", "-9.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T99"


With Brick
    .Reset
    .Name "R_2m_T100"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "-3.0", "3.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T100"


With Brick
    .Reset
    .Name "R_2m_T101"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "9.0", "15.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T101"


With Brick
    .Reset
    .Name "R_2m_T102"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "21.0", "27.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T102"


With Brick
    .Reset
    .Name "R_2m_T103"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "33.0", "39.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T103"


With Brick
    .Reset
    .Name "R_2m_T104"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "45.0", "51.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T104"


With Brick
    .Reset
    .Name "R_2m_T105"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "57.0", "63.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T105"


With Brick
    .Reset
    .Name "R_2m_T106"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "69.0", "75.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T106"


With Brick
    .Reset
    .Name "R_2m_T107"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "81.0", "87.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T107"


With Brick
    .Reset
    .Name "R_2m_T108"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "93.0", "99.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T108"


With Brick
    .Reset
    .Name "R_2m_T109"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "105.0", "111.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T109"


With Brick
    .Reset
    .Name "R_2m_T110"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "117.0", "123.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T110"


With Brick
    .Reset
    .Name "R_2m_T111"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "129.0", "135.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T111"


With Brick
    .Reset
    .Name "R_2m_T112"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "141.0", "147.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T112"


With Brick
    .Reset
    .Name "R_2m_T113"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "153.0", "159.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T113"


With Brick
    .Reset
    .Name "R_2m_T114"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "165.0", "171.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T114"


With Brick
    .Reset
    .Name "R_2m_T115"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "177.0", "183.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T115"


With Brick
    .Reset
    .Name "R_2m_T116"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "189.0", "195.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T116"


With Brick
    .Reset
    .Name "R_2m_T117"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "201.0", "207.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T117"


With Brick
    .Reset
    .Name "R_2m_T118"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "213.0", "219.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T118"


With Brick
    .Reset
    .Name "R_2m_T119"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "225.0", "231.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T119"


With Brick
    .Reset
    .Name "R_2m_T120"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "237.0", "243.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T120"


With Brick
    .Reset
    .Name "R_2m_T121"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "249.0", "255.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T121"


With Brick
    .Reset
    .Name "R_2m_T122"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "261.0", "267.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T122"


With Brick
    .Reset
    .Name "R_2m_T123"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "273.0", "279.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T123"


With Brick
    .Reset
    .Name "R_2m_T124"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "285.0", "291.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T124"


With Brick
    .Reset
    .Name "R_2m_T125"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "297.0", "303.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T125"


With Brick
    .Reset
    .Name "R_2m_T126"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "309.0", "315.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T126"


With Brick
    .Reset
    .Name "R_2m_T127"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "321.0", "327.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T127"


With Brick
    .Reset
    .Name "R_2m_T128"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "333.0", "339.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T128"


With Brick
    .Reset
    .Name "R_2m_T129"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "345.0", "351.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T129"


With Brick
    .Reset
    .Name "R_2m_T130"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "357.0", "363.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T130"


With Brick
    .Reset
    .Name "R_2m_T131"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "369.0", "375.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T131"


With Brick
    .Reset
    .Name "R_2m_T132"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "-21.0", "21.0"
    .Yrange "381.0", "387.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:R_2m_Cu", "Copper_2m:R_2m_T132"


With Brick
    .Reset
    .Name "DE_2m_pos"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "387.0", "393.0"
    .Yrange "2.0", "371.0"
    .Zrange "0", "0.035"
    .Create
End With


With Brick
    .Reset
    .Name "DE_2m_neg"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "387.0", "393.0"
    .Yrange "-371.0", "-2.0"
    .Zrange "0", "0.035"
    .Create
End With


With Brick
    .Reset
    .Name "DE_Tp0"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "15.0", "21.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp0"


With Brick
    .Reset
    .Name "DE_Tn0"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-21.0", "-15.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn0"


With Brick
    .Reset
    .Name "DE_Tp1"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "27.0", "33.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp1"


With Brick
    .Reset
    .Name "DE_Tn1"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-33.0", "-27.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn1"


With Brick
    .Reset
    .Name "DE_Tp2"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "39.0", "45.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp2"


With Brick
    .Reset
    .Name "DE_Tn2"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-45.0", "-39.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn2"


With Brick
    .Reset
    .Name "DE_Tp3"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "51.0", "57.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp3"


With Brick
    .Reset
    .Name "DE_Tn3"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-57.0", "-51.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn3"


With Brick
    .Reset
    .Name "DE_Tp4"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "63.0", "69.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp4"


With Brick
    .Reset
    .Name "DE_Tn4"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-69.0", "-63.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn4"


With Brick
    .Reset
    .Name "DE_Tp5"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "75.0", "81.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp5"


With Brick
    .Reset
    .Name "DE_Tn5"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-81.0", "-75.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn5"


With Brick
    .Reset
    .Name "DE_Tp6"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "87.0", "93.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp6"


With Brick
    .Reset
    .Name "DE_Tn6"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-93.0", "-87.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn6"


With Brick
    .Reset
    .Name "DE_Tp7"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "99.0", "105.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp7"


With Brick
    .Reset
    .Name "DE_Tn7"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-105.0", "-99.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn7"


With Brick
    .Reset
    .Name "DE_Tp8"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "111.0", "117.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp8"


With Brick
    .Reset
    .Name "DE_Tn8"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-117.0", "-111.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn8"


With Brick
    .Reset
    .Name "DE_Tp9"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "123.0", "129.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp9"


With Brick
    .Reset
    .Name "DE_Tn9"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-129.0", "-123.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn9"


With Brick
    .Reset
    .Name "DE_Tp10"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "135.0", "141.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp10"


With Brick
    .Reset
    .Name "DE_Tn10"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-141.0", "-135.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn10"


With Brick
    .Reset
    .Name "DE_Tp11"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "147.0", "153.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp11"


With Brick
    .Reset
    .Name "DE_Tn11"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-153.0", "-147.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn11"


With Brick
    .Reset
    .Name "DE_Tp12"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "159.0", "165.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp12"


With Brick
    .Reset
    .Name "DE_Tn12"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-165.0", "-159.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn12"


With Brick
    .Reset
    .Name "DE_Tp13"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "171.0", "177.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp13"


With Brick
    .Reset
    .Name "DE_Tn13"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-177.0", "-171.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn13"


With Brick
    .Reset
    .Name "DE_Tp14"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "183.0", "189.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp14"


With Brick
    .Reset
    .Name "DE_Tn14"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-189.0", "-183.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn14"


With Brick
    .Reset
    .Name "DE_Tp15"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "195.0", "201.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp15"


With Brick
    .Reset
    .Name "DE_Tn15"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-201.0", "-195.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn15"


With Brick
    .Reset
    .Name "DE_Tp16"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "207.0", "213.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp16"


With Brick
    .Reset
    .Name "DE_Tn16"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-213.0", "-207.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn16"


With Brick
    .Reset
    .Name "DE_Tp17"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "219.0", "225.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp17"


With Brick
    .Reset
    .Name "DE_Tn17"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-225.0", "-219.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn17"


With Brick
    .Reset
    .Name "DE_Tp18"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "231.0", "237.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp18"


With Brick
    .Reset
    .Name "DE_Tn18"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-237.0", "-231.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn18"


With Brick
    .Reset
    .Name "DE_Tp19"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "243.0", "249.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp19"


With Brick
    .Reset
    .Name "DE_Tn19"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-249.0", "-243.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn19"


With Brick
    .Reset
    .Name "DE_Tp20"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "255.0", "261.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp20"


With Brick
    .Reset
    .Name "DE_Tn20"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-261.0", "-255.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn20"


With Brick
    .Reset
    .Name "DE_Tp21"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "267.0", "273.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp21"


With Brick
    .Reset
    .Name "DE_Tn21"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-273.0", "-267.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn21"


With Brick
    .Reset
    .Name "DE_Tp22"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "279.0", "285.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp22"


With Brick
    .Reset
    .Name "DE_Tn22"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-285.0", "-279.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn22"


With Brick
    .Reset
    .Name "DE_Tp23"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "291.0", "297.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp23"


With Brick
    .Reset
    .Name "DE_Tn23"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-297.0", "-291.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn23"


With Brick
    .Reset
    .Name "DE_Tp24"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "303.0", "309.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp24"


With Brick
    .Reset
    .Name "DE_Tn24"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-309.0", "-303.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn24"


With Brick
    .Reset
    .Name "DE_Tp25"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "315.0", "321.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp25"


With Brick
    .Reset
    .Name "DE_Tn25"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-321.0", "-315.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn25"


With Brick
    .Reset
    .Name "DE_Tp26"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "327.0", "333.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp26"


With Brick
    .Reset
    .Name "DE_Tn26"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-333.0", "-327.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn26"


With Brick
    .Reset
    .Name "DE_Tp27"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "339.0", "345.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp27"


With Brick
    .Reset
    .Name "DE_Tn27"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-345.0", "-339.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn27"


With Brick
    .Reset
    .Name "DE_Tp28"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "351.0", "357.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp28"


With Brick
    .Reset
    .Name "DE_Tn28"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-357.0", "-351.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn28"


With Brick
    .Reset
    .Name "DE_Tp29"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "363.0", "369.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_Tp29"


With Brick
    .Reset
    .Name "DE_Tn29"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "369.0", "411.0"
    .Yrange "-369.0", "-363.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_neg", "Copper_2m:DE_Tn29"


With Brick
    .Reset
    .Name "HP2m_arm1"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "328.0", "390.0"
    .Yrange "8.5", "11.5"
    .Zrange "0", "0.035"
    .Create
End With


With Brick
    .Reset
    .Name "HP2m_arm2"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "328.0", "390.0"
    .Yrange "-11.5", "-8.5"
    .Zrange "0", "0.035"
    .Create
End With


With Brick
    .Reset
    .Name "HP2m_bar"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "328.0", "331.0"
    .Yrange "-11.5", "11.5"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:HP2m_arm1"

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:HP2m_bar"

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:HP2m_arm2"

Solid.Add "Copper_2m:DE_2m_pos", "Copper_2m:DE_2m_neg"


With Brick
    .Reset
    .Name "D1_2m_Cu"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "862.0", "868.0"
    .Yrange "-350.0", "350.0"
    .Zrange "0", "0.035"
    .Create
End With


With Brick
    .Reset
    .Name "D1_2m_T72"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-339.0", "-333.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T72"


With Brick
    .Reset
    .Name "D1_2m_T73"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-327.0", "-321.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T73"


With Brick
    .Reset
    .Name "D1_2m_T74"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-315.0", "-309.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T74"


With Brick
    .Reset
    .Name "D1_2m_T75"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-303.0", "-297.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T75"


With Brick
    .Reset
    .Name "D1_2m_T76"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-291.0", "-285.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T76"


With Brick
    .Reset
    .Name "D1_2m_T77"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-279.0", "-273.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T77"


With Brick
    .Reset
    .Name "D1_2m_T78"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-267.0", "-261.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T78"


With Brick
    .Reset
    .Name "D1_2m_T79"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-255.0", "-249.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T79"


With Brick
    .Reset
    .Name "D1_2m_T80"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-243.0", "-237.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T80"


With Brick
    .Reset
    .Name "D1_2m_T81"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-231.0", "-225.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T81"


With Brick
    .Reset
    .Name "D1_2m_T82"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-219.0", "-213.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T82"


With Brick
    .Reset
    .Name "D1_2m_T83"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-207.0", "-201.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T83"


With Brick
    .Reset
    .Name "D1_2m_T84"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-195.0", "-189.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T84"


With Brick
    .Reset
    .Name "D1_2m_T85"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-183.0", "-177.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T85"


With Brick
    .Reset
    .Name "D1_2m_T86"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-171.0", "-165.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T86"


With Brick
    .Reset
    .Name "D1_2m_T87"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-159.0", "-153.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T87"


With Brick
    .Reset
    .Name "D1_2m_T88"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-147.0", "-141.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T88"


With Brick
    .Reset
    .Name "D1_2m_T89"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-135.0", "-129.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T89"


With Brick
    .Reset
    .Name "D1_2m_T90"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-123.0", "-117.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T90"


With Brick
    .Reset
    .Name "D1_2m_T91"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-111.0", "-105.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T91"


With Brick
    .Reset
    .Name "D1_2m_T92"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-99.0", "-93.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T92"


With Brick
    .Reset
    .Name "D1_2m_T93"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-87.0", "-81.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T93"


With Brick
    .Reset
    .Name "D1_2m_T94"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-75.0", "-69.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T94"


With Brick
    .Reset
    .Name "D1_2m_T95"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-63.0", "-57.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T95"


With Brick
    .Reset
    .Name "D1_2m_T96"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-51.0", "-45.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T96"


With Brick
    .Reset
    .Name "D1_2m_T97"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-39.0", "-33.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T97"


With Brick
    .Reset
    .Name "D1_2m_T98"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-27.0", "-21.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T98"


With Brick
    .Reset
    .Name "D1_2m_T99"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-15.0", "-9.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T99"


With Brick
    .Reset
    .Name "D1_2m_T100"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "-3.0", "3.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T100"


With Brick
    .Reset
    .Name "D1_2m_T101"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "9.0", "15.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T101"


With Brick
    .Reset
    .Name "D1_2m_T102"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "21.0", "27.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T102"


With Brick
    .Reset
    .Name "D1_2m_T103"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "33.0", "39.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T103"


With Brick
    .Reset
    .Name "D1_2m_T104"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "45.0", "51.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T104"


With Brick
    .Reset
    .Name "D1_2m_T105"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "57.0", "63.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T105"


With Brick
    .Reset
    .Name "D1_2m_T106"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "69.0", "75.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T106"


With Brick
    .Reset
    .Name "D1_2m_T107"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "81.0", "87.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T107"


With Brick
    .Reset
    .Name "D1_2m_T108"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "93.0", "99.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T108"


With Brick
    .Reset
    .Name "D1_2m_T109"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "105.0", "111.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T109"


With Brick
    .Reset
    .Name "D1_2m_T110"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "117.0", "123.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T110"


With Brick
    .Reset
    .Name "D1_2m_T111"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "129.0", "135.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T111"


With Brick
    .Reset
    .Name "D1_2m_T112"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "141.0", "147.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T112"


With Brick
    .Reset
    .Name "D1_2m_T113"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "153.0", "159.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T113"


With Brick
    .Reset
    .Name "D1_2m_T114"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "165.0", "171.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T114"


With Brick
    .Reset
    .Name "D1_2m_T115"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "177.0", "183.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T115"


With Brick
    .Reset
    .Name "D1_2m_T116"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "189.0", "195.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T116"


With Brick
    .Reset
    .Name "D1_2m_T117"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "201.0", "207.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T117"


With Brick
    .Reset
    .Name "D1_2m_T118"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "213.0", "219.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T118"


With Brick
    .Reset
    .Name "D1_2m_T119"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "225.0", "231.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T119"


With Brick
    .Reset
    .Name "D1_2m_T120"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "237.0", "243.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T120"


With Brick
    .Reset
    .Name "D1_2m_T121"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "249.0", "255.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T121"


With Brick
    .Reset
    .Name "D1_2m_T122"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "261.0", "267.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T122"


With Brick
    .Reset
    .Name "D1_2m_T123"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "273.0", "279.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T123"


With Brick
    .Reset
    .Name "D1_2m_T124"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "285.0", "291.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T124"


With Brick
    .Reset
    .Name "D1_2m_T125"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "297.0", "303.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T125"


With Brick
    .Reset
    .Name "D1_2m_T126"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "309.0", "315.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T126"


With Brick
    .Reset
    .Name "D1_2m_T127"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "321.0", "327.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T127"


With Brick
    .Reset
    .Name "D1_2m_T128"
    .Component "Copper_2m"
    .Material "Copper_annealed"
    .Xrange "844.0", "886.0"
    .Yrange "333.0", "339.0"
    .Zrange "0", "0.035"
    .Create
End With

Solid.Add "Copper_2m:D1_2m_Cu", "Copper_2m:D1_2m_T128"


With Brick
    .Reset
    .Name "R_70cm_Cu"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "252.5", "267.5"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "-142.5", "142.5"
    .Create
End With


With Brick
    .Reset
    .Name "DE_70cm_pos"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "427.5", "442.5"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "2.0", "131.5"
    .Create
End With


With Brick
    .Reset
    .Name "DE_70cm_neg"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "427.5", "442.5"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "-131.5", "-2.0"
    .Create
End With


With Brick
    .Reset
    .Name "HP70_arm1"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "405.5", "435.0"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "6.75", "9.25"
    .Create
End With


With Brick
    .Reset
    .Name "HP70_arm2"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "405.5", "435.0"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "-9.25", "-6.75"
    .Create
End With


With Brick
    .Reset
    .Name "HP70_bar"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "405.5", "408.0"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "-9.25", "9.25"
    .Create
End With

Solid.Add "Copper_70cm:DE_70cm_pos", "Copper_70cm:HP70_arm1"

Solid.Add "Copper_70cm:DE_70cm_pos", "Copper_70cm:HP70_bar"

Solid.Add "Copper_70cm:DE_70cm_pos", "Copper_70cm:HP70_arm2"

Solid.Add "Copper_70cm:DE_70cm_pos", "Copper_70cm:DE_70cm_neg"


With Brick
    .Reset
    .Name "D1_70cm_Cu"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "492.5", "507.5"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "-121.0", "121.0"
    .Create
End With


With Brick
    .Reset
    .Name "D2_70cm_Cu"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "607.5", "622.5"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "-118.0", "118.0"
    .Create
End With


With Brick
    .Reset
    .Name "D3_70cm_Cu"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "747.5", "762.5"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "-115.0", "115.0"
    .Create
End With


With Brick
    .Reset
    .Name "D4_70cm_Cu"
    .Component "Copper_70cm"
    .Material "Copper_annealed"
    .Xrange "912.5", "927.5"
    .Yrange "0.8", "0.8350000000000001"
    .Zrange "-112.0", "112.0"
    .Create
End With


With DiscretePort
    .Reset
    .PortNumber "1"
    .Type "SParameter"
    .Label "Feed_2m_50Ohm"
    .Impedance "50.0"
    .Voltage "1.0"
    .Current "1.0"
    .SetP1 "False", "390", "-2", "0.0175"
    .SetP2 "False", "390", "2", "0.0175"
    .InvertDirection "False"
    .LocalCoordinates "False"
    .Monitor "True"
    .Radius "0.0"
    .Wire ""
    .Position "end1"
    .Create
End With
With DiscretePort
    .Reset
    .PortNumber "2"
    .Type "SParameter"
    .Label "Feed_70cm_50Ohm"
    .Impedance "50.0"
    .Voltage "1.0"
    .Current "1.0"
    .SetP1 "False", "435", "0.8175", "-2"
    .SetP2 "False", "435", "0.8175", "2"
    .InvertDirection "False"
    .LocalCoordinates "False"
    .Monitor "True"
    .Radius "0.0"
    .Wire ""
    .Position "end1"
    .Create
End With
With Monitor
    .Reset
    .Name "farfield (f=0.146)"
    .Domain "Frequency"
    .FieldType "Farfield"
    .Frequency "0.146"
    .Create
End With
With Monitor
    .Reset
    .Name "farfield (f=0.435)"
    .Domain "Frequency"
    .FieldType "Farfield"
    .Frequency "0.435"
    .Create
End With

'@ select_solver_type

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
ChangeSolverType "HF Time Domain"

'@ define time domain solver parameters

'[VERSION]2025.0|34.0.1|20240830[/VERSION]
Mesh.SetCreator "High Frequency" 

With Solver 
     .Method "Hexahedral"
     .CalculationType "TD-S"
     .StimulationPort "All"
     .StimulationMode "All"
     .SteadyStateLimit "-40"
     .MeshAdaption "False"
     .AutoNormImpedance "False"
     .NormingImpedance "50"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .RunDiscretizerOnly "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With


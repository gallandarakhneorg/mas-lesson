set terminal pdfcairo enhanced color

set key top left
set style data histogram
set style histogram rowstacked
set style fill solid border -1
set boxwidth 0.75

#set xlabel "Année"
set ylabel "Nombre de publications"
set xrange [0.5:5.5]                          # 5 rows -> bars at x = 1..5
set xtics ("2022" 1, "2023" 2, "2024" 3, "2025" 4, "2026" 5)
set yrange [0:*]
set grid ytics lc rgb "#cccccc" lw 1

set datafile separator comma

x0 = 0    # x position of the first bar (see note below)

plot 'ciad-publications.csv' \
     using 2:xtic(1) title "Journaux classés"        lc rgb "#2e7d32", \
     '' using 3      title "Journaux non classés"    lc rgb "#f9a825", \
     '' using 4      title "Conférences"            lc rgb "#1565c0", \
     '' using (x0+$0):($2>0 ? $2/2 : 1/0):2 \
        with labels center tc rgb "white" notitle, \
     '' using (x0+$0):($3>0 ? $2+$3/2 : 1/0):3 \
        with labels center tc rgb "black" notitle, \
     '' using (x0+$0):($4>0 ? $2+$3+$4/2 : 1/0):4 \
        with labels center tc rgb "white" notitle


# Plantilla LaTeX para Resúmenes de Exámenes

Esta plantilla está diseñada para crear resúmenes profesionales y bien estructurados para preparar exámenes universitarios.

## Características Principales

### ✨ Elementos Incluidos
- **Portada profesional** con información del estudiante y materia
- **Índice automático** para navegación fácil
- **Soporte completo para imágenes** con subcapturas y referencias
- **Tablas profesionales** con diferentes estilos y complejidad
- **Sistemas de referencias** automáticas para figuras, tablas y ecuaciones
- **Entornos personalizados** para destacar información importante
- **Fórmulas matemáticas** con formato profesional
- **Diagramas con TikZ** para representaciones gráficas
- **Código fuente** con sintaxis destacada
- **Bibliografía estructurada**

### 🎨 Diseño y Formato
- **Colores personalizados** para diferentes tipos de contenido
- **Encabezados y pies de página** informativos
- **Cajas destacadas** para conceptos, fórmulas y ejemplos
- **Diseño responsive** optimizado para impresión y lectura digital
- **Tipografía profesional** con jerarquía clara

## Estructura del Proyecto

```
Resumen/
├── plantilla_resumen.tex          # Archivo principal de LaTeX
├── imagenes/                      # Carpeta para todas las imágenes
│   ├── diagrama1.png             # Coloca aquí tus diagramas
│   ├── figura1.png               # Y todas las figuras
│   └── figura2.png               # Que necesites incluir
├── README.md                     # Este archivo de instrucciones
└── compilar.sh                   # Script para compilar automáticamente
```

## Cómo Usar la Plantilla

### 1. Personalización Inicial
Reemplaza los siguientes campos en el archivo `plantilla_resumen.tex`:
- `[MATERIA]` - Nombre de tu materia
- `[NÚMERO]` - Número del examen
- `[FECHA]` - Fecha del examen
- `[TU NOMBRE]` - Tu nombre completo
- `[NOMBRE DEL PROFESOR]` - Nombre del profesor
- `[TU CARRERA]` - Tu carrera universitaria

### 2. Agregar Contenido

#### Conceptos Importantes
```latex
\begin{conceptbox}
\textbf{Tu Concepto:} Descripción detallada
\begin{itemize}
    \item Punto importante 1
    \item Punto importante 2
\end{itemize}
\end{conceptbox}
```

#### Fórmulas Destacadas
```latex
\begin{formulabox}
\textbf{Nombre de la Fórmula:}
\begin{equation}
    \formula{tu\_formula\_aqui}
    \label{eq:etiqueta}
\end{equation}
\end{formulabox}
```

#### Ejemplos Prácticos
```latex
\begin{examplebox}
\textbf{Ejemplo:} Descripción del problema
[Solución paso a paso]
\end{examplebox}
```

### 3. Trabajar con Imágenes

#### Imagen Individual
```latex
\begin{figure}[H]
\centering
\includegraphics[width=0.6\textwidth]{imagenes/tu_imagen.png}
\caption{Descripción de tu imagen}
\label{fig:etiqueta}
\end{figure}
```

#### Múltiples Imágenes
```latex
\begin{figure}[H]
\centering
\begin{subfigure}{0.45\textwidth}
    \includegraphics[width=\textwidth]{imagenes/imagen1.png}
    \caption{Descripción 1}
\end{subfigure}
\hfill
\begin{subfigure}{0.45\textwidth}
    \includegraphics[width=\textwidth]{imagenes/imagen2.png}
    \caption{Descripción 2}
\end{subfigure}
\caption{Descripción general}
\end{figure}
```

### 4. Crear Tablas

#### Tabla Simple
```latex
\begin{table}[H]
\centering
\caption{Título de tu tabla}
\begin{tabular}{@{}lcc@{}}
\toprule
\textbf{Columna 1} & \textbf{Columna 2} & \textbf{Columna 3} \\
\midrule
Dato 1 & Dato 2 & Dato 3 \\
Dato 4 & Dato 5 & Dato 6 \\
\bottomrule
\end{tabular}
\end{table}
```

## Comandos Especiales Incluidos

### Destacar Información
- `\importante{texto}` - Texto en rojo y negrita
- `\definicion{texto}` - Texto en azul oscuro y negrita
- `\formula{ecuacion}` - Ecuación enmarcada
- `\nota{texto}` - Nota en cursiva y gris

### Referencias Automáticas
- `\ref{eq:etiqueta}` - Referencia a ecuación
- `\ref{fig:etiqueta}` - Referencia a figura
- `\ref{tab:etiqueta}` - Referencia a tabla

## Compilación

### Opción 1: Compilación Manual
```bash
pdflatex plantilla_resumen.tex
pdflatex plantilla_resumen.tex  # Segunda vez para referencias
```

### Opción 2: Script Automático
```bash
chmod +x compilar.sh
./compilar.sh
```

## Requisitos del Sistema

### Paquetes LaTeX Necesarios
- `inputenc`, `babel` - Codificación y idioma
- `geometry` - Márgenes y layout
- `amsmath`, `amsfonts`, `amssymb` - Matemáticas
- `graphicx`, `subcaption` - Imágenes
- `booktabs`, `array`, `longtable` - Tablas
- `xcolor`, `fancyhdr` - Colores y headers
- `hyperref`, `cite` - Enlaces y referencias
- `listings` - Código fuente
- `tikz` - Diagramas
- `mdframed` - Cajas personalizadas

### Distribuciones Recomendadas
- **TeX Live** (Linux/Windows)
- **MiKTeX** (Windows)
- **MacTeX** (macOS)

## Consejos de Uso

### 📝 Para Mejores Resultados
1. **Organiza tu contenido** antes de escribir en LaTeX
2. **Usa referencias** para todas las figuras, tablas y ecuaciones
3. **Compila frecuentemente** para detectar errores temprano
4. **Mantén las imágenes** en formato PNG o PDF para mejor calidad
5. **Usa nombres descriptivos** para las etiquetas de referencias

### 🎯 Optimización para Exámenes
1. **Prioriza información clave** usando las cajas destacadas
2. **Incluye ejemplos prácticos** que podrían aparecer en el examen
3. **Crea tablas de referencia rápida** para fórmulas importantes
4. **Usa el checklist** al final para repaso final

### 🔧 Solución de Problemas Comunes
- **Error de compilación**: Verifica que todos los paquetes estén instalados
- **Imágenes no aparecen**: Confirma que estén en la carpeta `imagenes/`
- **Referencias rotas**: Compila dos veces seguidas
- **Caracteres especiales**: Usa codificación UTF-8

## Personalización Avanzada

### Cambiar Colores
Modifica estas líneas en el preámbulo:
```latex
\definecolor{darkblue}{RGB}{0,51,102}
\definecolor{lightgray}{RGB}{240,240,240}
\definecolor{darkgreen}{RGB}{0,102,51}
```

### Agregar Nuevos Entornos
```latex
\newmdenv[
    backgroundcolor=tu_color,
    linecolor=color_borde,
    linewidth=2pt,
    frametitle=Título,
]{nombre_entorno}
```

## Ejemplos de Uso por Materia

### Matemáticas/Física
- Enfócate en fórmulas y demostraciones
- Usa muchos entornos `formulabox`
- Incluye gráficas y diagramas

### Programación
- Usa bloques `lstlisting` para código
- Incluye diagramas de flujo con TikZ
- Agrega ejemplos de algoritmos

### Ciencias Naturales
- Incluye muchas imágenes y diagramas
- Usa tablas para clasificaciones
- Agrega procesos paso a paso

### Ciencias Sociales
- Enfócate en definiciones y conceptos
- Usa tablas comparativas
- Incluye cronologías y mapas conceptuales

¡Tu plantilla está lista para usar! Solo necesitas agregar tu contenido específico y compilar.

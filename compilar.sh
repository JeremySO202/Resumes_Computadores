#!/bin/bash

# Script para compilar la plantilla de LaTeX automáticamente
# Autor: GitHub Copilot
# Fecha: 18 de septiembre de 2025

echo "🚀 Iniciando compilación de la plantilla LaTeX..."
echo "================================================="

# Verificar si existe el archivo principal
if [ ! -f "plantilla_resumen.tex" ]; then
    echo "❌ Error: No se encontró el archivo plantilla_resumen.tex"
    echo "   Asegúrate de estar en el directorio correcto."
    exit 1
fi

# Limpiar archivos temporales anteriores
echo "🧹 Limpiando archivos temporales anteriores..."
rm -f *.aux *.log *.toc *.out *.fdb_latexmk *.fls *.bbl *.blg

# Función para verificar si la compilación fue exitosa
check_compilation() {
    local log_file="$1"
    local compilation_stage="$2"
    
    # Verificar si hay errores fatales (no warnings)
    if grep -q "^!" "$log_file" || grep -q "Fatal error" "$log_file"; then
        echo "❌ Error en $compilation_stage"
        echo "📋 Errores encontrados:"
        grep -A 2 "^!" "$log_file" || tail -10 "$log_file"
        return 1
    fi
    
    # Verificar si se generó output
    if grep -q "Output written on" "$log_file"; then
        echo "✅ $compilation_stage exitosa"
        # Mostrar información del output
        grep "Output written on" "$log_file" | sed 's/Output written on/📄 Generado:/'
        return 0
    else
        echo "⚠️  $compilation_stage completada con advertencias"
        return 0
    fi
}

# Primera compilación
echo "� Primera compilación (generando estructura)..."
pdflatex -interaction=nonstopmode plantilla_resumen.tex > compilacion_log.txt 2>&1
if ! check_compilation "compilacion_log.txt" "Primera compilación"; then
    exit 1
fi

# Segunda compilación (para referencias cruzadas)
echo "🔄 Segunda compilación (resolviendo referencias)..."
pdflatex -interaction=nonstopmode plantilla_resumen.tex > compilacion_log.txt 2>&1
if ! check_compilation "compilacion_log.txt" "Segunda compilación"; then
    exit 1
fi
    exit 1
fi

# Verificar si se generó el PDF
if [ -f "plantilla_resumen.pdf" ]; then
    echo "🎉 ¡Compilación completada exitosamente!"
    echo "📄 PDF generado: plantilla_resumen.pdf"
    
    # Mostrar información del archivo
    echo "📊 Información del archivo:"
    ls -lh plantilla_resumen.pdf
    
    # Limpiar archivos temporales
    echo "🧹 Limpiando archivos temporales..."
    rm -f *.aux *.log *.toc *.out *.fdb_latexmk *.fls compilacion_log.txt
    
    echo "✨ ¡Todo listo! Puedes abrir plantilla_resumen.pdf"
    
    # Intentar abrir el PDF automáticamente (opcional)
    read -p "¿Quieres abrir el PDF automáticamente? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        if command -v xdg-open > /dev/null; then
            xdg-open plantilla_resumen.pdf
        elif command -v open > /dev/null; then
            open plantilla_resumen.pdf
        else
            echo "📱 No se pudo abrir automáticamente. Abre plantilla_resumen.pdf manualmente."
        fi
    fi
    
else
    echo "❌ Error: No se pudo generar el PDF"
    echo "📋 Revisa el log de compilación:"
    cat compilacion_log.txt
    exit 1
fi

echo "================================================="
echo "✅ Script de compilación terminado"

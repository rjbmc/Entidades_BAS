package org.bas.sevilla.util;

import java.util.ArrayList;
import java.util.List;

public class RelacionesUtil {
    public static List<String> obtenerTiposRelacion() {
        List<String> relaciones = new ArrayList<>();
        relaciones.add("Cónyuge / Pareja de hecho");
        relaciones.add("Hijo / Hija");
        relaciones.add("Padre / Madre");
        relaciones.add("Hermano / Hermana");
        relaciones.add("Otro familiar");
        relaciones.add("Persona conviviente (no familiar)");
        relaciones.add("Otros");
        return relaciones;
    }
}
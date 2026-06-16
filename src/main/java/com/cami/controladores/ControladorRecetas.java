package com.cami.controladores;

import java.util.HashMap;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class ControladorRecetas {

    // Arreglo con los nombres de las recetas
    private static String[] listaRecetas = {
        "Pizza",
        "Espagueti",
        "Lasaña"
    };

    // Guarda cada receta junto con su arreglo de ingredientes
    private static HashMap<String, String[]> recetasConIngredientes =
            new HashMap<String, String[]>();

    // Constructor que carga las recetas y sus ingredientes
    public ControladorRecetas() {

        String[] pizza = {
            "Pan",
            "Salsa de tomate",
            "Queso",
            "Pepperoni"
        };

        recetasConIngredientes.put("Pizza", pizza);

        String[] espagueti = {
            "Pasta",
            "Salsa de tomate",
            "Carne molida",
            "Queso parmesano"
        };

        recetasConIngredientes.put("Espagueti", espagueti);

        String[] lasaña = {
            "Pasta",
            "Salsa de tomate",
            "Queso",
            "Albahaca",
            "Espinaca",
            "Champiñones"
        };

        recetasConIngredientes.put("Lasaña", lasaña);
    }

    // Envía todas las recetas hacia recetas.jsp
    @GetMapping("/recetas")
    public String obtenerTodasLasRecetas(Model model) {

        model.addAttribute("listaRecetas", listaRecetas);

        return "recetas";
    }

    // Busca una receta por su nombre
    @GetMapping("/recetas/{nombre}")
    public String obtenerRecetaPorNombre(
            @PathVariable("nombre") String nombre,
            Model model) {

        if (recetasConIngredientes.containsKey(nombre)) {

            model.addAttribute("nombreReceta", nombre);
            model.addAttribute(
                    "ingredientes",
                    recetasConIngredientes.get(nombre)
            );

        } else {

            model.addAttribute(
                    "mensajeError",
                    "La receta no se encuentra en nuestra lista."
            );
        }

        return "detalleReceta";
    }
}






































package com.mycompany.gestorbd2;

import com.formdev.flatlaf.FlatLightLaf;
import javax.swing.*;

public class App extends JFrame {

    public App() {
        FlatLightLaf.install();
        setTitle("Sistema de Gestión Escolar");
        setSize(1000, 750);
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        setLocationRelativeTo(null);

        JTabbedPane tabs = new JTabbedPane();

        // Instancias de tus ventanas originales
        EstudianteFrame estudiantes = new EstudianteFrame();
        CursoFrame cursos = new CursoFrame();
        InscripcionFrame inscripciones = new InscripcionFrame();

        // NUEVO: conectar referencias para refrescar Inscripciones ===
        estudiantes.setInscripciones(inscripciones);
        cursos.setInscripciones(inscripciones);

        // Ocultar las ventanas independientes
        estudiantes.setVisible(false);
        cursos.setVisible(false);
        inscripciones.setVisible(false);

        // Agregar sus contenidos como pestañas
        tabs.add("Estudiantes", estudiantes.getContentPane());
        tabs.add("Cursos", cursos.getContentPane());
        tabs.add("Inscripciones", inscripciones.getContentPane());

        setContentPane(tabs);

        // (Opcional) al entrar a la pestaña de Inscripciones refrescar combos+lista
        tabs.addChangeListener(e -> {
            if (tabs.getSelectedIndex() == 2) {
                inscripciones.cargarCombos();
                inscripciones.listarInscripciones();
            }
        });
    }

    public static void main(String[] args) {
        SwingUtilities.invokeLater(() -> new App().setVisible(true));
    }
}
package EcoTrafico_CajaNegra {

    // =========================================================================
    // Sistema de Interés (SoI): unidad única en Caja Negra (sin descomponer)
    // =========================================================================
    part def PlataformaEcoTrafico;

    // =========================================================================
    // Entidades externas y actores (B1 / B3)
    // =========================================================================
    part def EntornoVialAtmosferico;
    part def EntornoEnergeticoSolar;
    part def GerenciaMovilidadAmbiente;
    part def AutoridadesMunicipalesAmbientales;
    part def OperadorCentroControl;
    part def AnalistaMovilidadAmbiente;
    part def CiudadanoConductor;
    part def PersonalOperacionMantenimiento;
    part def AdministradorSistema;
    part def InfraestructuraConectividad;
    part def ServicioAnaliticaFutura;

    // =========================================================================
    // B2 – Casos de uso (escenarios detallados en docs/02_Escenarios_B2.md)
    // =========================================================================
    use case def UC01_ConsultarCondicionesIntegradas {
        subject sistema : PlataformaEcoTrafico;
        actor analista : AnalistaMovilidadAmbiente;
        actor operador : OperadorCentroControl;
        objective {
            doc /* Consultar las condiciones ambientales y de flujo vehicular
                   integradas para una intersección, zona y periodo. */
        }
    }

    use case def UC02_GestionarAlertaUmbralAmbiental {
        subject sistema : PlataformaEcoTrafico;
        actor operador : OperadorCentroControl;
        objective {
            doc /* Recibir y consultar una alerta local en menos de 500 ms
                   cuando una medición válida supera un umbral ambiental definido. */
        }
    }

    use case def UC03_ConsultarHistoricosTendencias {
        subject sistema : PlataformaEcoTrafico;
        actor analista : AnalistaMovilidadAmbiente;
        actor gerencia : GerenciaMovilidadAmbiente;
        actor autoridades : AutoridadesMunicipalesAmbientales;
        objective {
            doc /* Recuperar y comparar series históricas integradas por zona
                   y periodo, identificando vacíos o intervalos sin cobertura. */
        }
    }

    use case def UC04_ConsultarInformacionPublica {
        subject sistema : PlataformaEcoTrafico;
        actor ciudadano : CiudadanoConductor;
        objective {
            doc /* Acceder a información pública, comprensible y autorizada sobre
                   las condiciones ambientales y de tránsito en corredores viales. */
        }
    }

    use case def UC05_GestionarContinuidadSincronizacion {
        subject sistema : PlataformaEcoTrafico;
        actor tecnico : PersonalOperacionMantenimiento;
        actor conectividad : InfraestructuraConectividad;
        objective {
            doc /* Asegurar la conservación local de al menos 50 lecturas ante
                   cortes de red y verificar su sincronización al restablecerse. */
        }
    }

    use case def UC06_RevisarCalidadEstadoInformacion {
        subject sistema : PlataformaEcoTrafico;
        actor administrador : AdministradorSistema;
        actor tecnico : PersonalOperacionMantenimiento;
        objective {
            doc /* Supervisar la validez, completitud y puntualidad de los
                   registros para distinguir datos válidos, inválidos o atrasados. */
        }
    }

    // =========================================================================
    // B3 – Contexto de Caja Negra y flujos que cruzan la frontera del SoI
    // (La semántica detallada de cada flujo se documenta en data/03_flujos_contexto_B3.csv)
    // =========================================================================
    abstract connection def FlujoContexto;

    part contexto {
        // Sistema de Interés (frontera única)
        part ecoTrafico : PlataformaEcoTrafico;

        // Entidades externas
        part entorno : EntornoVialAtmosferico;
        part energiaSolar : EntornoEnergeticoSolar;
        part gerencia : GerenciaMovilidadAmbiente;
        part autoridades : AutoridadesMunicipalesAmbientales;
        part operador : OperadorCentroControl;
        part analista : AnalistaMovilidadAmbiente;
        part ciudadano : CiudadanoConductor;
        part tecnico : PersonalOperacionMantenimiento;
        part administrador : AdministradorSistema;
        part conectividad : InfraestructuraConectividad;
        part analiticaFutura : ServicioAnaliticaFutura [0..1];

        // Intercambios que cruzan la frontera del SoI (FL-01 a FL-13)
        connection FL01 : FlujoContexto connect entorno to ecoTrafico;
        connection FL02 : FlujoContexto connect ecoTrafico to operador;
        connection FL03 : FlujoContexto connect ecoTrafico to analista;
        connection FL04 : FlujoContexto connect operador to ecoTrafico;
        connection FL05 : FlujoContexto connect ecoTrafico to ciudadano;
        connection FL06 : FlujoContexto connect conectividad to ecoTrafico;
        connection FL07 : FlujoContexto connect tecnico to ecoTrafico;
        connection FL08 : FlujoContexto connect ecoTrafico to analiticaFutura;
        connection FL09 : FlujoContexto connect ecoTrafico to conectividad;
        connection FL10 : FlujoContexto connect analista to ecoTrafico;
        connection FL11 : FlujoContexto connect administrador to ecoTrafico;
        connection FL12 : FlujoContexto connect ecoTrafico to gerencia;
        connection FL12_aut : FlujoContexto connect ecoTrafico to autoridades;
        connection FL13 : FlujoContexto connect energiaSolar to ecoTrafico;
    }

    // =========================================================================
    // Vistas del modelo (B2 y B3) para visualización en Syside
    // =========================================================================
    view def VistaModelo;

    view Vista_B3_ContextoYFlujos : VistaModelo {
        expose contexto::*;
        expose contexto::**;
    }

    view Vista_B3_EntidadesExternas : VistaModelo {
        expose PlataformaEcoTrafico;
        expose EntornoVialAtmosferico;
        expose EntornoEnergeticoSolar;
        expose GerenciaMovilidadAmbiente;
        expose AutoridadesMunicipalesAmbientales;
        expose OperadorCentroControl;
        expose AnalistaMovilidadAmbiente;
        expose CiudadanoConductor;
        expose PersonalOperacionMantenimiento;
        expose AdministradorSistema;
        expose InfraestructuraConectividad;
        expose ServicioAnaliticaFutura;
    }

    view Vista_B2_CasosDeUso : VistaModelo {
        expose PlataformaEcoTrafico;
        expose UC01_ConsultarCondicionesIntegradas;
        expose UC02_GestionarAlertaUmbralAmbiental;
        expose UC03_ConsultarHistoricosTendencias;
        expose UC04_ConsultarInformacionPublica;
        expose UC05_GestionarContinuidadSincronizacion;
        expose UC06_RevisarCalidadEstadoInformacion;
    }

    view Vista_B2_OperacionYAlertas : VistaModelo {
        expose PlataformaEcoTrafico;
        expose AnalistaMovilidadAmbiente;
        expose OperadorCentroControl;
        expose CiudadanoConductor;
        expose UC01_ConsultarCondicionesIntegradas;
        expose UC02_GestionarAlertaUmbralAmbiental;
        expose UC03_ConsultarHistoricosTendencias;
        expose UC04_ConsultarInformacionPublica;
    }

    view Vista_B2_ContinuidadYCalidad : VistaModelo {
        expose PlataformaEcoTrafico;
        expose PersonalOperacionMantenimiento;
        expose AdministradorSistema;
        expose InfraestructuraConectividad;
        expose UC05_GestionarContinuidadSincronizacion;
        expose UC06_RevisarCalidadEstadoInformacion;
    }
}
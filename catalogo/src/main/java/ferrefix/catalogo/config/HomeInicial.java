package ferrefix.catalogo.config;

import ferrefix.catalogo.service.HomeInicialService;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

@Component
public class HomeInicial implements ApplicationRunner {
    private final HomeInicialService home;
    public HomeInicial(HomeInicialService home) { this.home = home; }
    @Override public void run(ApplicationArguments args) throws Exception { home.inicializar(); }
}

package oficinasabatina.service;

import oficinasabatina.models.OficinaSabatina;
import oficinasabatina.repository.OficinaSabatinaRepository;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class OficinaSabatinaService {
    private final OficinaSabatinaRepository repository;
    public OficinaSabatinaService(OficinaSabatinaRepository repository){
        this.repository = repository;
    }

    public OficinaSabatina inscrever(Long id){

        OficinaSabatina oficina = repository.findById(id).orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Oficina não encontrada"));

        int inscritos = oficina.getTotalInscritos() == null ? 0 : oficina.getTotalInscritos();
        int vagas = oficina.getVagasMaximas();

        if (oficina.getLotada() != null && oficina.getLotada()){
            throw new ResponseStatusException(HttpStatus.CONFLICT,"A oficina está lotada");
        }

        if (inscritos >= vagas){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Não existem vagas disponíveis");
        }
        oficina.setTotalInscritos(inscritos + 1);
        oficina.setLotada(inscritos + 1 >= vagas);

        return repository.save(oficina);

    }
}

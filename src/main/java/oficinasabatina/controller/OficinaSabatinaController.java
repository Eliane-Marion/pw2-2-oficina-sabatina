package oficinasabatina.controller;

import oficinasabatina.models.OficinaSabatina;
import oficinasabatina.repository.OficinaSabatinaRepository;

import oficinasabatina.service.OficinaSabatinaService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

@RestController
@RequestMapping("/api/ofocinas")
public class OficinaSabatinaController {
    private final OficinaSabatinaRepository repository;
    public OficinaSabatinaController(OficinaSabatinaRepository repository, OficinaSabatinaService service){
        this.repository = repository;
        this.service = service;
    }

    @GetMapping
    public ResponseEntity<List<OficinaSabatina>> listar(){
        return ResponseEntity.ok(repository.findAll());
    }

    @GetMapping("/{id}")
    public ResponseEntity<OficinaSabatina> buscarPorId(@PathVariable Long id){
        OficinaSabatina oficina = repository.findById(id).orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Oficina não encontrada"));
        return ResponseEntity.ok(oficina);
    }

    @PostMapping
    public ResponseEntity<OficinaSabatina> cadastrar(
            @RequestBody OficinaSabatina oficina) {
        OficinaSabatina novaOficina = repository.save(oficina);
        return ResponseEntity.status(HttpStatus.CREATED).body(novaOficina);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> Excluir(@PathVariable Long id){
        if (!repository.existsById(id)){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Oficina não encontrada");
        }
        repository.deleteById(id);
        return ResponseEntity.noContent().build();
    }
    private final OficinaSabatinaService service;

    public ResponseEntity<OficinaSabatina> inscrever(@PathVariable Long id){
        OficinaSabatina oficina = service.inscrever(id);
        return ResponseEntity.ok(oficina);
    }

}

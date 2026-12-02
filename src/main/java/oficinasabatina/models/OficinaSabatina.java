package oficinasabatina.models;

import jakarta.persistence.*;



@Entity
@Table(name = "OficinaSabatina")
public class OficinaSabatina {

    @Id
    @Column(name = "ID")
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "NM_OFICI")
    private String nomeOficina;

    @Column(name = "TUTOR")
    private String tutor;

    @Column(name = "SALA")
    private String sala;

    @Column(name = "VG_MAX")
    private Integer vagasMaximas;

    @Column(name = "TOTAL_INSC")
    private Integer totalInscritos;

    @Column(name = "LOTADA")
    private Boolean lotada;

    public Integer getTotalInscritos(){
        return totalInscritos;
    }
    public void setTotalInscritos(Integer valor){
        totalInscritos = valor;
    }

    public Boolean getLotada() {
        return lotada;
    }

    public void setLotada(Boolean valor) {
        lotada = valor;
    }

    public Integer getVagasMaximas() {
        return vagasMaximas;
    }

    public void setVagasMaximas(Integer valor) {
        -vagasMaximas = valor;
    }

    public OficinaSabatina() {
    }
}
package br.com.etechoracio.ingressos.entity;

import jakarta.persistence.*;
import lombok.*;
import br.com.etechoracio.ingressos.enums.EspecialidadeEnum;

@Builder
@Getter
@Setter
@AllArgsConstructor
@Entity
@Table(name="TBL_TUTOR")
public class Tutor {
    @Id
    @Column(name = "ID_PROFESSOR")
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NonNull
    @Column(name = "TX_NOME")
    private String nome;

    @NonNull
    @Column(name = "TX_EMAIL")
    private String email;

    @NonNull
    @Column(name = "TX_ESPECIALIDADE")
    private EspecialidadeEnum especialidade;

}

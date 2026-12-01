# ------------------------------------------------------------------
# Observatório de Experiências de Sinistros (UNIFAL-MG)
# Simulação de uma carteira fictícia de seguro de automóvel
#
# Frequência: Poisson com taxa dependente da idade e da exposição
# Severidade: Gama (média R$ 4.000)
# Saída:      arquivos/bases/carteira-auto.csv
# Licença:    CC BY 4.0
# ------------------------------------------------------------------

set.seed(2026)
n <- 10000

idade     <- sample(18:80, n, replace = TRUE)
regiao    <- sample(c("Sul de Minas", "Capital", "Interior"), n,
                    replace = TRUE, prob = c(0.5, 0.2, 0.3))
exposicao <- round(runif(n, 0.25, 1), 2)

taxa_base <- ifelse(idade < 25, 0.25, ifelse(idade > 65, 0.14, 0.10))
fator_reg <- c("Sul de Minas" = 1.0, "Capital" = 1.4, "Interior" = 0.9)[regiao]
lambda    <- exposicao * taxa_base * fator_reg

n_sinistros <- rpois(n, lambda)

media_sev <- 4000
forma     <- 2
valor_total <- vapply(
  n_sinistros,
  function(k) if (k == 0) 0 else sum(rgamma(k, shape = forma, rate = forma / media_sev)),
  numeric(1)
)

# Prêmio puro por perfil + 30% de carregamento
premio <- round(1.30 * lambda * media_sev, 2)

carteira <- data.frame(
  id          = seq_len(n),
  idade       = idade,
  regiao      = unname(regiao),
  exposicao   = exposicao,
  n_sinistros = n_sinistros,
  valor_total = round(valor_total, 2),
  premio      = premio
)

dir.create("arquivos/bases", recursive = TRUE, showWarnings = FALSE)
write.csv(carteira, "arquivos/bases/carteira-auto.csv", row.names = FALSE)

# Resumo rápido
cat("Frequência média:", round(mean(n_sinistros / exposicao), 3), "\n")
cat("Sinistralidade (perdas / prêmios):",
    round(sum(valor_total) / sum(premio), 3), "\n")

# Optionnel. Depuis la racine du dépôt, avec les extraits locaux dans prive/.
d <- read.csv("prive/ventes.csv")
v <- read.csv("prive/volumes_source.csv")
stopifnot(all(d$year==2018+(d$quarter-1)%/%4),all(d$volume>0),
          all(d$unit_price>0,na.rm=TRUE))
d$autre <- as.integer(substr(d$calendarquarter,4,7))
d$t <- (d$autre-2018)*4+as.integer(substr(d$calendarquarter,2,2))
stopifnot(all(v$volume==as.numeric(tapply(d$volume,d$t,sum))))
message("Divergences sur l'année : ",sum(d$year!=d$autre))
# Synthèse par période et segment. Les prix absents ne retirent aucun volume.
summarise <- function(k) {
  out <- do.call(rbind,lapply(split(d,list(k,d$MediCureX)), function(s) {
    p <- s$unit_price
    ok <- is.finite(p)
    data.frame(marque=s$MediCureX[1],n=nrow(s),n_prix=sum(ok),volume=sum(s$volume),
      somme_prix_volume=sum(p[ok]*s$volume[ok]),volume_avec_prix=sum(s$volume[ok]),
      moy_log_volume=mean(log(s$volume)),moy_log_prix=mean(log(p[ok])))
  }))
  out$periode <- rep(sort(unique(k)),2)
  out
}
write.csv(summarise(d$quarter),"data/trimestres.csv",row.names=FALSE)
alt <- summarise(d$t)
write.csv(alt[c("periode","marque","volume")],"data/calendrier_alternatif.csv",row.names=FALSE)

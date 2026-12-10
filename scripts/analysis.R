# Lancer depuis la racine du dépôt, avec R de base.
dir.create("resultats",showWarnings=FALSE)
export <- function(x,n) write.csv(x,paste0("resultats/",n,".csv"),row.names=FALSE)
d <- read.csv("data/trimestres.csv")
alt <- read.csv("data/calendrier_alternatif.csv")
annual <- function(x) {
  z <- aggregate(volume ~ annee + marque,transform(x,annee=2018+(periode-1)%/%4),sum)
  a <- z$volume[z$marque==1]
  b <- z$volume[z$marque==0]
  data.frame(annee=sort(unique(z$annee)),MediCureX=a,autres=b,part_pct=100*a/(a+b))
}
a <- annual(d)
export(a,"volumes_annuels")
export(annual(alt),"sensibilite_dates")
p <- aggregate(cbind(somme_prix_volume,volume_avec_prix,n,n_prix) ~ marque,d,sum)
p$prix_pondere <- p$somme_prix_volume/p$volume_avec_prix
export(p,"prix")
# Moyennes des logarithmes pondérées par les effectifs disponibles.
# Les indicatrices trimestrielles absorbent les facteurs communs à chaque trimestre.
model <- function(y,w,label) {
  m <- lm(y ~ marque + factor(periode),data=d,weights=w)
  b <- unname(coef(m)["marque"])
  data.frame(indicateur=label,n=sum(w),cellules=nrow(d),beta=b,ecart_pct=100*expm1(b))
}
mods <- rbind(model(d$moy_log_volume,d$n,"volume_par_ligne"),
              model(d$moy_log_prix,d$n_prix,"prix_unitaire"))
export(mods,"modeles")
print(list(a,annual(alt),p,mods))
draw <- function(slide=FALSE) {
  if(!slide)
  par(mfrow=c(1,2),mar=c(3,4,3,1),mgp=c(2,.6,0),col.main="#173853",fg="#506881")
  for(j in 1:2) {
    if(slide) par(fig=c(.04+.46*(j-1),.04+.46*j,.20,.65),new=TRUE,mar=c(2,3.3,2,1),mgp=c(2,.5,0),cex=.84,col.main="#173853")
    y <- if(j==1) a$MediCureX/1e6 else a$part_pct
    plot(a$annee,y,axes=FALSE,type="n",xlab="",ylab="",xlim=c(2017.7,2022.3),
         ylim=if(j==1)c(9,10.3) else c(.79,.88))
    abline(h=pretty(y),col="#DFE7EE")
    axis(1,a$annee,tick=FALSE)
    axis(2,las=1,tick=FALSE)
    title(if(j==1)"Volumes de MediCureX (millions)" else "Part des volumes observés (%)",adj=0)
    lines(a$annee,y,type="o",pch=16,col=if(j==1)"#08776C" else "#A34724",lwd=2.5)
    text(a$annee,y,formatC(y,digits=if(j==1)2 else 3,format="f",decimal.mark=","),pos=3,cex=.86)
  }
}
png("resultats/ventes.png",width=1760,height=660,res=148)
draw()
invisible(dev.off())
writeLines(capture.output(sessionInfo()),"resultats/session.txt")
source("scripts/entretiens.R",encoding="UTF-8")
source("scripts/synthese.R",encoding="UTF-8")

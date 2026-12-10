# Termes et fréquences saisis manuellement dans le script initial.
# Positionnement fixe pour reproduire la visualisation sans extension R.
mots <- c("Concurrence","Instabilité","Rentabilité","Défis","Incertitude","Marché",
          "Produit","Mexique","Coût","Distribution","Disponibilité","Stratégie",
          "Santé","Qualité","Efficacité","Marketing","Pharmaceutique","Expert",
          "Logistique","Patients","Responsable","Client")
freq <- c(12,10,10,8,8,8,7,7,6,6,5,5,5,5,5,5,5,4,4,4,4,4)
write.csv(data.frame(mots,freq),"resultats/termes.csv",row.names=FALSE)
cloud <- function() {
  par(mar=rep(0,4))
  plot.new()
  plot.window(c(0,100),c(0,100))
  rows <- list(c(17,12,19,14),c(4,2,7),c(9,1,6),c(8,3,13),c(10,5,11),c(18,15,20,16,21,22))
  for(i in seq_along(rows)) {
    ids <- rows[[i]]
    sizes <- freq[ids]/4.8
    widths <- strwidth(mots[ids],font=2)*sizes
    gap <- 3
    x <- cumsum(widths+gap)-widths/2-gap
    x <- x+(100-max(x+widths/2))/2
    text(x,111-17*i,mots[ids],font=2,cex=sizes,col=c("#123957","#08776C","#9E4423")[1+ids%%3])
  }
}
png("resultats/nuage.png",width=1650,height=620,res=140)
cloud()
invisible(dev.off())

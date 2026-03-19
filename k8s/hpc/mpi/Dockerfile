# ============================================================
# Dockerfile per workload MPI su Kubernetes / HPC
# ============================================================
# Questo Dockerfile è progettato per creare un'immagine container ottimizzata per l'esecuzione di workload MPI (Message Passing Interface) in un ambiente Kubernetes o HPC (High-Performance Computing). L'immagine include OpenMPI, una delle implementazioni più popolari di MPI, e le librerie necessarie per eseguire applicazioni MPI in modo efficiente. Inoltre, il Dockerfile è configurato per consentire l'esecuzione di container come root, facilitando così l'uso di MPI in ambienti dove i container potrebbero essere eseguiti con privilegi elevati. Questa immagine è ideale per eseguire applicazioni scientifiche e HPC che richiedono comunicazione tra processi distribuiti su più nodi in un cluster Kubernetes o HPC.

FROM ubuntu:22.04

# ------------------------------------------------------------
# Variabili di ambiente
# ------------------------------------------------------------   
# Impostazione di variabili d'ambiente per consentire l'esecuzione di container come root e per configurare OpenMPI in modo da permettere l'esecuzione di processi MPI con privilegi elevati, migliorando così la compatibilità e la flessibilità dell'immagine container per l'esecuzione di workload MPI in ambienti Kubernetes o HPC.
# La variabile "DEBIAN_FRONTEND=noninteractive" è impostata per evitare che il processo di installazione dei pacchetti richieda input interattivo, consentendo così un'installazione fluida e automatizzata dei pacchetti necessari per eseguire workload MPI in un ambiente Kubernetes o HPC. Le variabili "OMPI_ALLOW_RUN_AS_ROOT" e "OMPI_ALLOW_RUN_AS_ROOT_CONFIRM" sono impostate su 1 per consentire l'esecuzione di processi MPI con privilegi elevati, migliorando così la compatibilità e la flessibilità dell'immagine container per l'esecuzione di workload MPI in ambienti Kubernetes o HPC.
# In sintesi, queste variabili d'ambiente sono configurate per consentire l'esecuzione di container come root e per configurare OpenMPI in modo da permettere l'esecuzione di processi MPI con privilegi elevati, migliorando così la compatibilità e la flessibilità dell'immagine container per l'esecuzione di workload MPI in ambienti Kubernetes o HPC.
# Per applicare queste configurazioni, è possibile utilizzare il comando "docker build" per creare l'immagine container e poi eseguire i container con le opzioni appropriate per consentire l'esecuzione come root, garantendo così che i processi MPI possano essere eseguiti con i privilegi necessari per funzionare correttamente in un ambiente Kubernetes o HPC.
# In questo modo, l'immagine container risultante sarà ottimizzata per eseguire workload MPI in ambienti Kubernetes o HPC, consentendo agli utenti di sfruttare appieno le funzionalità di MPI e di eseguire applicazioni scientifiche e HPC in modo efficiente e senza interruzioni.
#
# La variabile d'ambiente "OMPI_ALLOW_RUN_AS_ROOT" è configurata su 1 per consentire l'esecuzione di processi MPI con privilegi elevati, migliorando così la compatibilità e la flessibilità dell'immagine container per l'esecuzione di workload MPI in ambienti Kubernetes o HPC. Questa configurazione consente ai processi MPI di essere eseguiti con i privilegi necessari per funzionare correttamente in un ambiente Kubernetes o HPC, migliorando così le prestazioni complessive del cluster e la stabilità delle applicazioni in esecuzione in un ambiente di cloud scientifico o HPC.
# La variabile d'ambiente "OMPI_ALLOW_RUN_AS_ROOT_CONFIRM" è configurata su 1 per abilitare l'esecuzione di processi MPI con privilegi elevati, migliorando così la compatibilità e la flessibilità dell'immagine container per l'esecuzione di workload MPI in ambienti Kubernetes o HPC. Questa configurazione consente ai processi MPI di essere eseguiti con i privilegi necessari per funzionare correttamente in un ambiente Kubernetes o HPC, migliorando così le prestazioni complessive del cluster e la stabilità delle applicazioni in esecuzione in un ambiente di cloud scientifico o HPC.

ENV DEBIAN_FRONTEND=noninteractive \
    OMPI_ALLOW_RUN_AS_ROOT=1 \ 
    OMPI_ALLOW_RUN_AS_ROOT_CONFIRM=1 

# ------------------------------------------------------------
# Installazione pacchetti di base + OpenMPI
# ------------------------------------------------------------
# L'installazione dei pacchetti di base e di OpenMPI è ottimizzata per un ambiente Kubernetes o HPC, con l'installazione di build-essential per la compilazione di applicazioni MPI, openmpi-bin e openmpi-common per fornire i binari e i file comuni di OpenMPI, libopenmpi-dev per le librerie di sviluppo di OpenMPI, libibverbs-dev per il supporto alle comunicazioni InfiniBand, libnuma-dev per il supporto alla gestione della memoria NUMA, python3 e python3-pip per il supporto a Python e ca-certificates per la gestione dei certificati SSL. Questa configurazione consente di eseguire workload MPI in modo efficiente e senza interruzioni in un ambiente Kubernetes o HPC, migliorando così le prestazioni complessive del cluster e la stabilità delle applicazioni in esecuzione in un ambiente di cloud scientifico o HPC.
# Per applicare questa configurazione, è possibile utilizzare il comando "docker build" per creare l'immagine container, garantendo così che tutti i pacchetti necessari per eseguire workload MPI siano installati e configurati correttamente per funzionare in un ambiente Kubernetes o HPC.
# In questo modo, l'immagine container risultante sarà ottimizzata per eseguire workload MPI in ambienti Kubernetes o HPC, consentendo agli utenti di sfruttare appieno le funzionalità di MPI e di eseguire applicazioni scientifiche e HPC in modo efficiente e senza interruzioni.
# La rimozione dei file di lista dei pacchetti dopo l'installazione è una pratica comune per ridurre la dimensione dell'immagine container, migliorando così le prestazioni complessive del cluster e la stabilità delle applicazioni in esecuzione in un ambiente di cloud scientifico o HPC. Questa configurazione consente di mantenere l'immagine container leggera e ottimizzata per eseguire workload MPI in ambienti Kubernetes o HPC, migliorando così le prestazioni complessive del cluster e la stabilità delle applicazioni in esecuzione in un ambiente di cloud scientifico o HPC.

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    openmpi-bin \
    openmpi-common \
    libopenmpi-dev \
    libibverbs-dev \
    libnuma-dev \
    python3 \
    python3-pip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# ------------------------------------------------------------
# Directory di lavoro
# ------------------------------------------------------------
# La directory di lavoro è impostata su /opt/mpi, che è un percorso comune per le applicazioni MPI, consentendo agli utenti di organizzare i loro file e script MPI in modo efficiente all'interno del container. Questa configurazione consente di mantenere l'immagine container organizzata e ottimizzata per eseguire workload MPI in ambienti Kubernetes o HPC, migliorando così le prestazioni complessive del cluster e la stabilità delle applicazioni in esecuzione in un ambiente di cloud scientifico o HPC.
WORKDIR /opt/mpi

# ------------------------------------------------------------
# Copia script di entrypoint
# ------------------------------------------------------------
# Lo script di entrypoint è copiato nella directory /entrypoint.sh all'interno del container e viene reso eseguibile, consentendo così di eseguire automaticamente lo script quando il container viene avviato. Questa configurazione consente di automatizzare l'esecuzione di comandi o script specifici all'avvio del container, migliorando così la facilità d'uso e l'efficienza dell'immagine container per eseguire workload MPI in ambienti Kubernetes o HPC.
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# ------------------------------------------------------------
# Copia eventuali programmi MPI (es. mpi_hello)
# ------------------------------------------------------------
# La copia di eventuali programmi MPI, come mpi_hello.c, nella directory di lavoro del container consente agli utenti di avere un esempio di programma MPI pronto per essere compilato ed eseguito, facilitando così l'apprendimento e l'uso di MPI in ambienti Kubernetes o HPC. Questa configurazione consente agli utenti di testare rapidamente le funzionalità di MPI e di eseguire applicazioni scientifiche e HPC in modo efficiente e senza interruzioni in un ambiente Kubernetes o HPC.
# Per applicare questa configurazione, è possibile utilizzare il comando "docker build" per creare l'immagine container, garantendo così che il programma MPI sia incluso e pronto per essere compilato ed eseguito all'interno del container, migliorando così le prestazioni complessive del cluster e la stabilità delle applicazioni in esecuzione in un ambiente di cloud scientifico o HPC.
COPY mpi_hello.c /opt/mpi/mpi_hello.c

# Compila un esempio MPI (opzionale)
# La compilazione di un esempio MPI, come mpi_hello.c, all'interno del Dockerfile consente agli utenti di avere un programma MPI pronto per essere eseguito non appena il container viene avviato, facilitando così l'apprendimento e l'uso di MPI in ambienti Kubernetes o HPC. Questa configurazione consente agli utenti di testare rapidamente le funzionalità di MPI e di eseguire applicazioni scientifiche e HPC in modo efficiente e senza interruzioni in un ambiente Kubernetes o HPC.
RUN mpicc mpi_hello.c -o mpi_hello

# ------------------------------------------------------------
# Entrypoint
# ------------------------------------------------------------
# L'entrypoint è configurato per eseguire lo script /entrypoint.sh quando il container viene avviato, consentendo così di automatizzare l'esecuzione di comandi o script specifici all'avvio del container, migliorando così la facilità d'uso e l'efficienza dell'immagine container per eseguire workload MPI in ambienti Kubernetes o HPC. Questa configurazione consente agli utenti di eseguire automaticamente le operazioni necessarie per avviare i processi MPI o per eseguire altre attività specifiche all'avvio del container, migliorando così le prestazioni complessive del cluster e la stabilità delle applicazioni in esecuzione in un ambiente di cloud scientifico o HPC.
ENTRYPOINT ["/entrypoint.sh"]

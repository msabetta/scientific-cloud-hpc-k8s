// mpi_hello.c
// Un semplice programma MPI che stampa un messaggio "Hello world" da ogni processo, insieme al nome del processore, al rank del processo e al numero totale di processi. Questo programma è utile per testare la configurazione di MPI e per verificare che i processi MPI siano in grado di comunicare tra loro in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.
// Per compilare questo programma, è possibile utilizzare il comando "mpicc mpi_hello.c -o mpi_hello", che utilizza il compilatore MPI per creare un eseguibile chiamato "mpi_hello". Per eseguire il programma, è possibile utilizzare il comando "mpirun -np 4 ./mpi_hello", che avvia 4 processi MPI per eseguire il programma, migliorando così la facilità d'uso e l'efficienza dell'immagine container per eseguire workload MPI in ambienti Kubernetes o HPC.
// Per ulteriori informazioni su MPI e su come utilizzarlo in ambienti Kubernetes o HPC, è possibile consultare la documentazione ufficiale di MPI e le risorse online disponibili, migliorando così la conoscenza e l'uso di MPI in un ambiente di cloud scientifico o HPC.

#include <mpi.h> // Include la libreria MPI, che fornisce le funzioni e le definizioni necessarie per utilizzare MPI in un programma C, consentendo così di scrivere applicazioni parallele che possono essere eseguite in ambienti Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.
#include <stdio.h> // Include la libreria standard di input/output, che fornisce le funzioni per la gestione dell'input e dell'output in C, consentendo così di stampare messaggi e informazioni durante l'esecuzione del programma MPI, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.

int main(int argc, char** argv) {
    // Initialize the MPI environment
    MPI_Init(NULL, NULL); // Inizializza l'ambiente MPI, consentendo ai processi MPI di comunicare tra loro e di eseguire operazioni parallele in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.

    // Get the number of processes
    int world_size; // Ottiene il numero totale di processi MPI, consentendo ai processi di conoscere la dimensione del gruppo di processi e di coordinare le operazioni in modo efficiente in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.
    MPI_Comm_size(MPI_COMM_WORLD, &world_size); // Ottiene la dimensione del comunicatore MPI, consentendo ai processi di conoscere il numero totale di processi MPI e di coordinare le operazioni in modo efficiente in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.

    // Get the rank of the process
    int world_rank; // Ottiene il rank del processo MPI, consentendo ai processi di identificarsi univocamente all'interno del gruppo di processi e di coordinare le operazioni in modo efficiente in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.
    MPI_Comm_rank(MPI_COMM_WORLD, &world_rank); // Ottiene il rank del processo all'interno del comunicatore MPI, consentendo ai processi di identificarsi univocamente e di coordinare le operazioni in modo efficiente in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.

    // Get the name of the processor
    char processor_name[MPI_MAX_PROCESSOR_NAME]; // Ottiene il nome del processore su cui è in esecuzione il processo MPI, consentendo ai processi di identificare il nodo o la macchina su cui sono in esecuzione e di coordinare le operazioni in modo efficiente in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.
    int name_len; // Variabile per memorizzare la lunghezza del nome del processore, consentendo di gestire correttamente la stringa del nome del processore e di coordinare le operazioni in modo efficiente in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.
    MPI_Get_processor_name(processor_name, &name_len); // Ottiene il nome del processore e la sua lunghezza, consentendo ai processi di identificare il nodo o la macchina su cui sono in esecuzione e di coordinare le operazioni in modo efficiente in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.

    // Print off a hello world message
    printf("Hello world from processor %s, rank %d out of %d processors\n",
           processor_name, world_rank, world_size); // Stampa un messaggio "Hello world" che include il nome del processore, il rank del processo e il numero totale di processi, consentendo di verificare che i processi MPI siano in grado di comunicare tra loro e di eseguire operazioni parallele in un ambiente Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.

    // Finalize the MPI environment.
    MPI_Finalize(); // Finalizza l'ambiente MPI, consentendo ai processi MPI di terminare correttamente e di liberare le risorse allocate durante l'esecuzione del programma, migliorando così la stabilità e l'efficienza dell'immagine container per eseguire workload MPI in ambienti Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.
    
    return 0; // Restituisce 0 per indicare che il programma è terminato correttamente, migliorando così la stabilità e l'efficienza dell'immagine container per eseguire workload MPI in ambienti Kubernetes o HPC, migliorando così la tracciabilità e la gestione dei processi MPI in un ambiente di cloud scientifico o HPC.
}
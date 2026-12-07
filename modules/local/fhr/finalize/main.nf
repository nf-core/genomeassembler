include { sampleId } from '../upstream/modules/utils/main'

process FHR_FINALIZE {
    tag "${meta.id}"
    label 'fhr'

    conda "${moduleDir}/../../../nf-core/fairbioheaders/combine/environment.yml"
    container "${workflow.containerEngine in ['singularity', 'apptainer'] && !task.ext.singularity_pull_docker_container
        ? 'https://community-cr-prod.seqera.io/docker/registry/v2/blobs/sha256/3a/3a69700529d3e088166672547fbd632315145414a75ee81a1686e1208038a937/data'
        : 'community.wave.seqera.io/library/fair-bioheaders:0.9.0--71029206d3ce1119'}"

    input:
    tuple val(meta), path(fasta, stageAs: 'sequence/*'), path(yaml, stageAs: 'metadata/*')

    output:
    tuple val(meta), path("${meta.id}.fhr.fasta"), emit: sequence
    tuple val(meta), path("${meta.id}.fhr.yaml"), emit: yaml

    script:
    def id = sampleId(meta)
    """
    cp -- "${fasta}" "${id}.fhr.fasta"
    cp -- "${yaml}" "${id}.fhr.yaml"
    """
}

# Capítulo 9: Containerization

## Core Idea
Empacote o serviço Go em imagem Docker, implante com Deployment e Service no Kubernetes, opere o dia dois com autoscaling, rolling updates e canary, proteja imagens, runtime, rede e segredos, e use probes de saúde. Go também fala com Docker e Kubernetes por APIs oficiais.

## Frameworks Introduced
- **Fluxo básico de container**: escrever o servidor, escrever o `Dockerfile`, `docker build -t my-go-server .`, `docker run -p 8080:8080 my-go-server`, testar com `curl`, `docker tag` e `docker push` para o registry.
- **Fluxo de deploy no Kubernetes**: `deployment.yaml` (réplicas, imagem, `containerPort`) mais `service.yaml` (`selector`, `port`, `targetPort`, `type: LoadBalancer`, ou `NodePort` no minikube), `kubectl apply -f`, `kubectl get pods`, `kubectl get svc`.
- **Ferramentas de dia dois**: HPA, VPA, Cluster Autoscaler, rolling update, canary, `kubectl rollout`, Helm, Kustomize, Prometheus e Grafana, service mesh (Istio, Linkerd).
- **Segurança em camadas**: imagem, runtime, rede, segredos, RBAC, Pod Security Standards, admission controllers, service accounts, criptografia e certificados, auditoria.
- **Três probes de saúde**: liveness, readiness e startup.

## Key Concepts
- **HPA**: ajusta réplicas pela CPU ou por métrica customizada (exemplo: `kubectl autoscale deployment my-deployment --cpu-percent=50 --min=1 --max=10`).
- **Cluster Autoscaler**: muda o número de nós; só olha Pods não agendáveis (pending), não CPU nem memória dos Pods.
- **`maxSurge` e `maxUnavailable`**: velocidade e disponibilidade do rolling update; com 3 réplicas e `maxSurge: 2` o teto é de 5 Pods.
- **Canary**: novo Deployment com poucas réplicas recebe pequena parte do tráfego; aumenta em etapas ou volta atrás.
- **Kustomize**: base mais overlays por ambiente, aplicado com `kubectl apply -k`.
- **Liveness**: falha reinicia o container. **Readiness**: falha tira o Pod do balanceador. **Startup**: protege inicialização lenta antes de liveness e readiness.
- **Pod Security Standards**: Privileged, Baseline, Restricted.
- **RBAC**: Role, ClusterRole, RoleBinding, ClusterRoleBinding.
- **client-go e controller-runtime**: cliente oficial do Kubernetes em Go e framework para controllers e operators.

## Mental Models
- Use readiness para "pronto para receber tráfego" e liveness para "travado, precisa reiniciar"; não use a mesma checagem para os dois.
- Use canary em vez de um cluster de teste duplicado quando quiser validar com tráfego real.
- Use overlays do Kustomize para variar réplicas e specs entre dev, staging e produção sem copiar YAML.

## Anti-patterns
- **`latest` na imagem do Deployment**: não é reproduzível nem permite rollback claro.
- **Rodar como root, FS gravável, todas as capabilities**: use `runAsUser`, `capabilities.drop: ALL` e `readOnlyRootFilesystem: true`.
- **Segredo versionado ou só em base64**: Secret do Kubernetes é base64, não criptografia; ative criptografia em repouso ou use Vault, AWS Secrets Manager ou Azure Key Vault.
- **Pods sem limites de recursos**: um container monopoliza o nó.
- **Rede aberta entre Pods**: use NetworkPolicy e mTLS via service mesh.
- **Imagem sem varredura nem assinatura**: faça scan (Trivy, Clair, Anchore) no CI e assine (Cosign, Notary).

## Code Examples
```dockerfile
FROM golang:1.23
WORKDIR /app
COPY . .
RUN go build -o server .
EXPOSE 8080
CMD ["./server"]
```
- **What it demonstrates**: Dockerfile mínimo do livro (a versão multi-stage do Cap 2 gera imagem menor).

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: my-go-server-deployment
spec:
  replicas: 3
  minReadySeconds: 5
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 2
      maxUnavailable: 1
  selector:
    matchLabels:
      app: my-go-server
  template:
    metadata:
      labels:
        app: my-go-server
    spec:
      containers:
        - name: my-go-server-container
          image: username/my-go-server:1.0.0
          ports:
            - containerPort: 8080
          livenessProbe:
            httpGet: { path: /healthz, port: 8080 }
            initialDelaySeconds: 3
            periodSeconds: 10
          readinessProbe:
            httpGet: { path: /ready, port: 8080 }
            initialDelaySeconds: 5
            periodSeconds: 5
          securityContext:
            runAsUser: 1000
            capabilities: { drop: ["ALL"] }
            readOnlyRootFilesystem: true
```
- **What it demonstrates**: Deployment com rolling update, probes e `securityContext`, juntando trechos do capítulo (e tag fixa em vez de `latest`).

## Reference Tables
| Probe | Pergunta | Se falhar |
|---|---|---|
| Liveness | O container está vivo? | Reinicia |
| Readiness | Pode receber tráfego? | Sai do balanceador do Service |
| Startup | Já terminou de iniciar? | Mata e reinicia; liveness e readiness só valem depois |

Formas de probe: HTTP GET, TCP socket, exec.

| Camada de segurança | Medidas |
|---|---|
| Imagem | Base mínima (Alpine), scan, assinatura |
| Runtime | Falco ou Sysdig, requests e limits, `securityContext` |
| Rede | NetworkPolicy, mTLS com Istio ou Linkerd |
| Segredos | Secrets com criptografia em repouso, Vault ou gerenciador na nuvem |
| Acesso | RBAC, service accounts, Pod Security Admission, OPA/Gatekeeper |

## Worked Example
O capítulo leva um servidor Go "Hello, World!" na porta 8080 de ponta a ponta: `server.go`, Dockerfile, `docker build`, `docker run -p 8080:8080`, push ao Docker Hub, Deployment de 3 réplicas e Service `LoadBalancer` (porta 80 para `targetPort` 8080), `kubectl apply` e verificação com `kubectl get pods`, `kubectl get services` e `minikube service`. Para atualizar: `kubectl set image deployment/my-deployment my-container=myimage:2.0` e acompanhar com `kubectl rollout status`, com `kubectl rollout undo` para reverter.

Nota de precisão: o livro usa `kubectl autoscale deployment ... --cpu-percent`, `helm install --name` (sintaxe do Helm 2, hoje `helm install <nome> <chart>`), `patchesStrategicMerge` (obsoleto no Kustomize recente, use `patches`) e `types.ContainerStartOptions` (hoje `container.StartOptions`). Confira as versões atuais antes de aplicar.

## Key Takeaways
1. Fixe versões da imagem e da base; prefira build multi-stage e usuário sem privilégio.
2. Ofereça `/healthz` e `/ready` no serviço Go e configure os três probes.
3. Defina requests, limits, HPA e uma estratégia de rolling update explícita.
4. Escaneie e assine imagens no CI; aplique NetworkPolicy, RBAC mínimo e Pod Security Restricted.
5. Gerencie configuração por ambiente com Helm ou Kustomize.
6. Use `client-go` e `controller-runtime` quando o próprio serviço Go precisa operar o cluster.

## Connects To
- **Ch 2**: build, cross-compile e Dockerfile multi-stage.
- **Ch 4**: arquitetura do Kubernetes.
- **Ch 8**: auto scaling e disponibilidade.
- **Ch 10**: CI/CD e nuvem.
- **Ch 11**: segurança de servidor.

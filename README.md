# Remember

AppProject -> Define los permisos y límites de un conjunto de aplicaciones.
Application -> Define qué recursos debe desplegar ArgoCD, desde dónde y dónde desplegarlos.

```
[root@bastion ilba-gitops]# oc -n ilba-argocd get appprojects
[root@bastion ilba-gitops]# oc -n ilba-argocd get applications
```

# ilba-gitops

Carpetas:
* bootstrap: ficheros necesarios para arrancar ArgoCD.

# Instalación desde 0

```
[root@bastion ilba-gitops]# cd bootstrap/
[root@bastion bootstrap]# ./node-config.sh --apply
[root@bastion bootstrap]# ./install.sh
```

```
[root@bastion ilba-gitops]# oc apply -f root/01-projects/ilba-root.yaml
[root@bastion ilba-gitops]# oc apply -f bootstrap/argocd-root-application.yaml
```

# Comando git:

```
$ git add . && git commit -m "$(date +%Y%m%d)" && git push
```


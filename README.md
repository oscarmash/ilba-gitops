# ilba-gitops

Carpetas:
* bootstrap: ficheros necesarios para arrancar ArgoCD.

# Instalación desde 0

```
[root@bastion ilba-gitops]# cd bootstrap/
[root@bastion bootstrap]# ./install.sh
```

```
[root@bastion ilba-gitops]# oc apply -f root/01-projects/ilba-root.yaml
```

# Comando git:

```
$ git add . && git commit -m "$(date +%Y%m%d)" && git push
```


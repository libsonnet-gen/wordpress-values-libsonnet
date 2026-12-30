{
  autoscaling: {
    // Enable Horizontal POD autoscaling for WordPress
    //
    // Default: `false`
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    // Maximum number of WordPress replicas
    //
    // Default: `11`
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    // Minimum number of WordPress replicas
    //
    // Default: `1`
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    // Target CPU utilization percentage
    //
    // Default: `50`
    withTargetCPU(targetCPU): { autoscaling+: { targetCPU: targetCPU } },
    // Target Memory utilization percentage
    //
    // Default: `50`
    withTargetMemory(targetMemory): { autoscaling+: { targetMemory: targetMemory } },
  },
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  containerPorts: {
    // WordPress HTTP container port
    //
    // Default: `8080`
    withHttp(http): { containerPorts+: { http: http } },
    // WordPress HTTPS container port
    //
    // Default: `8443`
    withHttps(https): { containerPorts+: { https: https } },
  },
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      // List of capabilities to be dropped
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // List of capabilities to be dropped
      //
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Set container's Security Context seccomp profile
      //
      // Default: `"RuntimeDefault"`
      withType(type): { containerSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Set container's Security Context allowPrivilegeEscalation
    //
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Enabled containers' Security Context
    //
    // Default: `true`
    withEnabled(enabled): { containerSecurityContext+: { enabled: enabled } },
    // Set container's Security Context privileged
    //
    // Default: `false`
    withPrivileged(privileged): { containerSecurityContext+: { privileged: privileged } },
    // Set container's Security Context readOnlyRootFilesystem
    //
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Set containers' Security Context runAsGroup
    //
    // Default: `1001`
    withRunAsGroup(runAsGroup): { containerSecurityContext+: { runAsGroup: runAsGroup } },
    // Set container's Security Context runAsNonRoot
    //
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    // Set containers' Security Context runAsUser
    //
    // Default: `1001`
    withRunAsUser(runAsUser): { containerSecurityContext+: { runAsUser: runAsUser } },
    // [object,nullable] Set SELinux options in container
    withSeLinuxOptions(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } },
    // [object,nullable] Set SELinux options in container
    //
    // **Note:** This function merges passed data with existing values
    withSeLinuxOptionsMixin(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } },
    withSeccompProfile(seccompProfile): { containerSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { containerSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  diagnosticMode: {
    // Transforms each element using the function f.
    mapArgs(f): { diagnosticMode+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { diagnosticMode+: { command: std.map(f, super.command) } },
    // Args to override all containers in the deployment
    withArgs(args): { diagnosticMode+: { args: if std.isArray(v=args) then args else [args] } },
    // Args to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { diagnosticMode+: { args+: if std.isArray(v=args) then args else [args] } },
    // Command to override all containers in the deployment
    withCommand(command): { diagnosticMode+: { command: if std.isArray(v=command) then command else [command] } },
    // Command to override all containers in the deployment
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { diagnosticMode+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable diagnostic mode (all probes will be disabled and the command will be overridden)
    //
    // Default: `false`
    withEnabled(enabled): { diagnosticMode+: { enabled: enabled } },
  },
  externalCache: {
    // External cache server host
    //
    // Default: `"localhost"`
    withHost(host): { externalCache+: { host: host } },
    // External cache server port
    //
    // Default: `11211`
    withPort(port): { externalCache+: { port: port } },
  },
  externalDatabase: {
    // External Database database name
    //
    // Default: `"bitnami_wordpress"`
    withDatabase(database): { externalDatabase+: { database: database } },
    // The name of an existing secret with database credentials. Evaluated as a template
    //
    // Default: `""`
    withExistingSecret(existingSecret): { externalDatabase+: { existingSecret: existingSecret } },
    // External Database server host
    //
    // Default: `"localhost"`
    withHost(host): { externalDatabase+: { host: host } },
    // External Database user password
    //
    // Default: `""`
    withPassword(password): { externalDatabase+: { password: password } },
    // External Database server port
    //
    // Default: `3306`
    withPort(port): { externalDatabase+: { port: port } },
    // External Database username
    //
    // Default: `"bn_wordpress"`
    withUser(user): { externalDatabase+: { user: user } },
  },
  fips: {
    // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
    //
    // Default: `""`
    withOpenssl(openssl): { fips+: { openssl: openssl } },
  },
  global: {
    compatibility: {
      openshift: {
        // Adapt the securityContext sections of the deployment to make them compatible with Openshift restricted-v2 SCC: remove runAsUser, runAsGroup and fsGroup and let the platform use their allowed default IDs. Possible values: auto (apply if the detected running cluster is Openshift), force (perform the adaptation always), disabled (do not perform adaptation)
        //
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    security: {
      // Allows skipping image verification
      //
      // Default: `false`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Default value for the FIPS configuration (allowed values: '', restricted, relaxed, off). Can be overridden by the 'fips' object
    //
    // Default: `"restricted"`
    withDefaultFips(defaultFips): { global+: { defaultFips: defaultFips } },
    // Global default StorageClass for Persistent Volume(s)
    //
    // Default: `""`
    withDefaultStorageClass(defaultStorageClass): { global+: { defaultStorageClass: defaultStorageClass } },
    // Global Docker registry secret names as an array
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
  },
  // Helpers to construct a single item of `hostAliases`.
  //
  // [array] WordPress pod host aliases
  hostAliases: {
    // Transforms each element using the function f.
    mapHostnames(f): { hostnames: std.map(f, super.hostnames) },
    withHostnames(hostnames): { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] },
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] },
    // Default: `"127.0.0.1"`
    withIp(ip): { ip: ip },
  },
  httpRoute: {
    // Transforms each element using the function f.
    mapExtraRules(f): { httpRoute+: { extraRules: std.map(f, super.extraRules) } },
    // Transforms each element using the function f.
    mapFilters(f): { httpRoute+: { filters: std.map(f, super.filters) } },
    // Transforms each element using the function f.
    mapHostnames(f): { httpRoute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapMatches(f): { httpRoute+: { matches: std.map(f, super.matches) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } },
    // Helpers to construct a single item of `matches`.
    //
    // [array] List of match rules applied to the HTTPRoute for the default svc backend reference
    matches: {
      path: {
        // Default: `"PathPrefix"`
        withType(type): { path+: { type: type } },
        // Default: `"/"`
        withValue(value): { path+: { value: value } },
      },
      withPath(path): { path: path },
      // **Note:** This function merges passed data with existing values
      withPathMixin(path): { path+: path },
    },
    // Additional annotations for the HTTPRoute resource
    withAnnotations(annotations): { httpRoute+: { annotations: annotations } },
    // Additional annotations for the HTTPRoute resource
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { httpRoute+: { annotations+: annotations } },
    // Enable HTTPRoute generation for WordPress
    //
    // Default: `false`
    withEnabled(enabled): { httpRoute+: { enabled: enabled } },
    // List of extra rules applied to the HTTPRoute
    withExtraRules(extraRules): { httpRoute+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // List of extra rules applied to the HTTPRoute
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { httpRoute+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // List of filter rules applied to the HTTPRoute for the default svc backend reference
    withFilters(filters): { httpRoute+: { filters: if std.isArray(v=filters) then filters else [filters] } },
    // List of filter rules applied to the HTTPRoute for the default svc backend reference
    //
    // **Note:** This function appends passed data to existing values
    withFiltersMixin(filters): { httpRoute+: { filters+: if std.isArray(v=filters) then filters else [filters] } },
    // [array] List of hostnames matching HTTP header
    withHostnames(hostnames): { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // [array] List of hostnames matching HTTP header
    //
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Additional labels for the HTTPRoute resource
    withLabels(labels): { httpRoute+: { labels: labels } },
    // Additional labels for the HTTPRoute resource
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { httpRoute+: { labels+: labels } },
    // [array] List of match rules applied to the HTTPRoute for the default svc backend reference
    withMatches(matches): { httpRoute+: { matches: if std.isArray(v=matches) then matches else [matches] } },
    // [array] List of match rules applied to the HTTPRoute for the default svc backend reference
    //
    // **Note:** This function appends passed data to existing values
    withMatchesMixin(matches): { httpRoute+: { matches+: if std.isArray(v=matches) then matches else [matches] } },
    // Gateways the HTTPRoute is attached to. If unspecified, it'll be attached to Gateway named 'gateway' in the same namespace.
    withParentRefs(parentRefs): { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // Gateways the HTTPRoute is attached to. If unspecified, it'll be attached to Gateway named 'gateway' in the same namespace.
    //
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Specify if debug values should be set
    //
    // Default: `false`
    withDebug(debug): { image+: { debug: debug } },
    // WordPress image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // WordPress image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // WordPress image pull secrets
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // WordPress image pull secrets
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] WordPress image registry
    //
    // Default: `"registry-1.docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [default: REPOSITORY_NAME/wordpress] WordPress image repository
    //
    // Default: `"bitnami/wordpress"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"latest"`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Transforms each element using the function f.
    mapExtraHosts(f): { ingress+: { extraHosts: std.map(f, super.extraHosts) } },
    // Transforms each element using the function f.
    mapExtraPaths(f): { ingress+: { extraPaths: std.map(f, super.extraPaths) } },
    // Transforms each element using the function f.
    mapExtraRules(f): { ingress+: { extraRules: std.map(f, super.extraRules) } },
    // Transforms each element using the function f.
    mapExtraTls(f): { ingress+: { extraTls: std.map(f, super.extraTls) } },
    // Transforms each element using the function f.
    mapSecrets(f): { ingress+: { secrets: std.map(f, super.secrets) } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Force Ingress API version (automatically detected if not set)
    //
    // Default: `""`
    withApiVersion(apiVersion): { ingress+: { apiVersion: apiVersion } },
    // Enable ingress record generation for WordPress
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    // An array with additional hostname(s) to be covered with the ingress record. The host names are templated and thus can contain other variable references.
    withExtraHosts(extraHosts): { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // An array with additional hostname(s) to be covered with the ingress record. The host names are templated and thus can contain other variable references.
    //
    // **Note:** This function appends passed data to existing values
    withExtraHostsMixin(extraHosts): { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // An array with additional arbitrary paths that may need to be added to the ingress under the main host
    withExtraPaths(extraPaths): { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // An array with additional arbitrary paths that may need to be added to the ingress under the main host
    //
    // **Note:** This function appends passed data to existing values
    withExtraPathsMixin(extraPaths): { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // Additional rules to be covered with this ingress record
    withExtraRules(extraRules): { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // Additional rules to be covered with this ingress record
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // TLS configuration for additional hostname(s) to be covered with this ingress record
    withExtraTls(extraTls): { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // TLS configuration for additional hostname(s) to be covered with this ingress record
    //
    // **Note:** This function appends passed data to existing values
    withExtraTlsMixin(extraTls): { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // Default host for the ingress record. The hostname is templated and thus can contain other variable references.
    //
    // Default: `"wordpress.local"`
    withHostname(hostname): { ingress+: { hostname: hostname } },
    // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
    //
    // Default: `""`
    withIngressClassName(ingressClassName): { ingress+: { ingressClassName: ingressClassName } },
    // Default path for the ingress record
    //
    // Default: `"/"`
    withPath(path): { ingress+: { path: path } },
    // Ingress path type
    //
    // Default: `"ImplementationSpecific"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
    // Custom TLS certificates as secrets
    withSecrets(secrets): { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } },
    // Custom TLS certificates as secrets
    //
    // **Note:** This function appends passed data to existing values
    withSecretsMixin(secrets): { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } },
    // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
    //
    // Default: `false`
    withSelfSigned(selfSigned): { ingress+: { selfSigned: selfSigned } },
    // Enable TLS configuration for the host defined at `ingress.hostname` parameter
    //
    // Default: `false`
    withTls(tls): { ingress+: { tls: tls } },
    // Adds www subdomain to default cert
    //
    // Default: `false`
    withTlsWwwPrefix(tlsWwwPrefix): { ingress+: { tlsWwwPrefix: tlsWwwPrefix } },
  },
  livenessProbe: {
    tcpSocket: {
      // Default: `"http"`
      withPort(port): { livenessProbe+: { tcpSocket+: { port: port } } },
    },
    // Enable livenessProbe on WordPress containers
    //
    // Default: `true`
    withEnabled(enabled): { livenessProbe+: { enabled: enabled } },
    // Failure threshold for livenessProbe
    //
    // Default: `6`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for livenessProbe
    //
    // Default: `120`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for livenessProbe
    //
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for livenessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    withTcpSocket(tcpSocket): { livenessProbe+: { tcpSocket: tcpSocket } },
    // **Note:** This function merges passed data with existing values
    withTcpSocketMixin(tcpSocket): { livenessProbe+: { tcpSocket+: tcpSocket } },
    // Timeout seconds for livenessProbe
    //
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapArgs(f): { args: std.map(f, super.args) },
  // Transforms each element using the function f.
  mapCommand(f): { command: std.map(f, super.command) },
  // Transforms each element using the function f.
  mapExtraContainerPorts(f): { extraContainerPorts: std.map(f, super.extraContainerPorts) },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  // Transforms each element using the function f.
  mapExtraEnvVars(f): { extraEnvVars: std.map(f, super.extraEnvVars) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapSidecars(f): { sidecars: std.map(f, super.sidecars) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  mariadb: {
    auth: {
      // MariaDB custom database
      //
      // Default: `"bitnami_wordpress"`
      withDatabase(database): { mariadb+: { auth+: { database: database } } },
      // MariaDB custom user password
      //
      // Default: `""`
      withPassword(password): { mariadb+: { auth+: { password: password } } },
      // MariaDB root password
      //
      // Default: `""`
      withRootPassword(rootPassword): { mariadb+: { auth+: { rootPassword: rootPassword } } },
      // MariaDB custom user name
      //
      // Default: `"bn_wordpress"`
      withUsername(username): { mariadb+: { auth+: { username: username } } },
    },
    networkPolicy: {
      // [object] Labels to match pods in the same release to allow traffic from
      ingressReleaseMatchLabels: {
        // Default: `"wordpress"`
        withAppKubernetesIoComponent(appKubernetesIoComponent): { mariadb+: { networkPolicy+: { ingressReleaseMatchLabels+: { 'app.kubernetes.io/component': appKubernetesIoComponent } } } },
      },
      // Allow access from pods with client label set to "true". Ignored if `mariadb.networkPolicy.allowExternal` is true.
      //
      // Default: `false`
      withAddExternalClientAccess(addExternalClientAccess): { mariadb+: { networkPolicy+: { addExternalClientAccess: addExternalClientAccess } } },
      // Don't require server label for connections
      //
      // Default: `false`
      withAllowExternal(allowExternal): { mariadb+: { networkPolicy+: { allowExternal: allowExternal } } },
      // Enable NetworkPolicy for MariaDB
      //
      // Default: `true`
      withEnabled(enabled): { mariadb+: { networkPolicy+: { enabled: enabled } } },
      // [object] Labels to match pods in the same release to allow traffic from
      withIngressReleaseMatchLabels(ingressReleaseMatchLabels): { mariadb+: { networkPolicy+: { ingressReleaseMatchLabels: ingressReleaseMatchLabels } } },
      // [object] Labels to match pods in the same release to allow traffic from
      //
      // **Note:** This function merges passed data with existing values
      withIngressReleaseMatchLabelsMixin(ingressReleaseMatchLabels): { mariadb+: { networkPolicy+: { ingressReleaseMatchLabels+: ingressReleaseMatchLabels } } },
    },
    primary: {
      fips: {
        // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
        //
        // Default: `""`
        withOpenssl(openssl): { mariadb+: { primary+: { fips+: { openssl: openssl } } } },
      },
      persistence: {
        // Transforms each element using the function f.
        mapAccessModes(f): { mariadb+: { primary+: { persistence+: { accessModes: std.map(f, super.accessModes) } } } },
        // [array] Persistent Volume access modes
        withAccessModes(accessModes): { mariadb+: { primary+: { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
        // [array] Persistent Volume access modes
        //
        // **Note:** This function appends passed data to existing values
        withAccessModesMixin(accessModes): { mariadb+: { primary+: { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
        // Enable persistence on MariaDB using PVC(s)
        //
        // Default: `true`
        withEnabled(enabled): { mariadb+: { primary+: { persistence+: { enabled: enabled } } } },
        // Persistent Volume size
        //
        // Default: `"8Gi"`
        withSize(size): { mariadb+: { primary+: { persistence+: { size: size } } } },
        // Persistent Volume storage class
        //
        // Default: `""`
        withStorageClass(storageClass): { mariadb+: { primary+: { persistence+: { storageClass: storageClass } } } },
      },
      withFips(fips): { mariadb+: { primary+: { fips: fips } } },
      // **Note:** This function merges passed data with existing values
      withFipsMixin(fips): { mariadb+: { primary+: { fips+: fips } } },
      withPersistence(persistence): { mariadb+: { primary+: { persistence: persistence } } },
      // **Note:** This function merges passed data with existing values
      withPersistenceMixin(persistence): { mariadb+: { primary+: { persistence+: persistence } } },
      // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
      withResources(resources): { mariadb+: { primary+: { resources: resources } } },
      // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { mariadb+: { primary+: { resources+: resources } } },
      // Set container resources according to one common preset (allowed values: none, nano, small, medium, large, xlarge, 2xlarge). This is ignored if primary.resources is set (primary.resources is recommended for production).
      //
      // Default: `"micro"`
      withResourcesPreset(resourcesPreset): { mariadb+: { primary+: { resourcesPreset: resourcesPreset } } },
    },
    // MariaDB architecture. Allowed values: `standalone` or `replication`
    //
    // Default: `"standalone"`
    withArchitecture(architecture): { mariadb+: { architecture: architecture } },
    withAuth(auth): { mariadb+: { auth: auth } },
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { mariadb+: { auth+: auth } },
    // Deploy a MariaDB server to satisfy the applications database requirements
    //
    // Default: `true`
    withEnabled(enabled): { mariadb+: { enabled: enabled } },
    withNetworkPolicy(networkPolicy): { mariadb+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { mariadb+: { networkPolicy+: networkPolicy } },
    withPrimary(primary): { mariadb+: { primary: primary } },
    // **Note:** This function merges passed data with existing values
    withPrimaryMixin(primary): { mariadb+: { primary+: primary } },
  },
  memcached: {
    auth: {
      // Enable Memcached authentication
      //
      // Default: `false`
      withEnabled(enabled): { memcached+: { auth+: { enabled: enabled } } },
      // Existing secret with Memcached credentials (must contain a value for `memcached-password` key)
      //
      // Default: `""`
      withExistingPasswordSecret(existingPasswordSecret): { memcached+: { auth+: { existingPasswordSecret: existingPasswordSecret } } },
      // Memcached admin password
      //
      // Default: `""`
      withPassword(password): { memcached+: { auth+: { password: password } } },
      // Memcached admin user
      //
      // Default: `""`
      withUsername(username): { memcached+: { auth+: { username: username } } },
    },
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { memcached+: { fips+: { openssl: openssl } } },
    },
    service: {
      // Memcached service port
      //
      // Default: `11211`
      withPort(port): { memcached+: { service+: { port: port } } },
    },
    withAuth(auth): { memcached+: { auth: auth } },
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { memcached+: { auth+: auth } },
    // Deploy a Memcached server for caching database queries
    //
    // Default: `false`
    withEnabled(enabled): { memcached+: { enabled: enabled } },
    withFips(fips): { memcached+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { memcached+: { fips+: fips } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { memcached+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { memcached+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, small, medium, large, xlarge, 2xlarge). This is ignored if resources is set (resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { memcached+: { resourcesPreset: resourcesPreset } },
    withService(service): { memcached+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { memcached+: { service+: service } },
  },
  metrics: {
    containerPorts: {
      // Prometheus exporter container port
      //
      // Default: `9117`
      withMetrics(metrics): { metrics+: { containerPorts+: { metrics: metrics } } },
    },
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { metrics+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { metrics+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { metrics+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { metrics+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { metrics+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { metrics+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { metrics+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Enabled containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { containerSecurityContext+: { enabled: enabled } } },
      // Set container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { metrics+: { containerSecurityContext+: { privileged: privileged } } },
      // Set container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { metrics+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set containers' Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { metrics+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Set container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { metrics+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set containers' Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { metrics+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { metrics+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { metrics+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { metrics+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { metrics+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    fips: {
      // Configure Golang FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `"restricted"`
      withGolang(golang): { metrics+: { fips+: { golang: golang } } },
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { metrics+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { metrics+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Apache exporter image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { metrics+: { image+: { digest: digest } } },
      // Apache exporter image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { metrics+: { image+: { pullPolicy: pullPolicy } } },
      // Apache exporter image pull secrets
      withPullSecrets(pullSecrets): { metrics+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Apache exporter image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { metrics+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Apache exporter image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { metrics+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/apache-exporter] Apache exporter image repository
      //
      // Default: `"bitnami/apache-exporter"`
      withRepository(repository): { metrics+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { metrics+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable livenessProbe on Prometheus exporter containers
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { metrics+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `15`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { metrics+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    readinessProbe: {
      // Enable readinessProbe on Prometheus exporter containers
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { metrics+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { metrics+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // [object] Additional custom annotations for Metrics service
      annotations: {
        // Default: `"{{ .Values.metrics.containerPorts.metrics }}"`
        withPrometheusIoPort(prometheusIoPort): { metrics+: { service+: { annotations+: { 'prometheus.io/port': prometheusIoPort } } } },
        // Default: `"true"`
        withPrometheusIoScrape(prometheusIoScrape): { metrics+: { service+: { annotations+: { 'prometheus.io/scrape': prometheusIoScrape } } } },
      },
      ports: {
        // Prometheus metrics service port
        //
        // Default: `9150`
        withMetrics(metrics): { metrics+: { service+: { ports+: { metrics: metrics } } } },
      },
      // [object] Additional custom annotations for Metrics service
      withAnnotations(annotations): { metrics+: { service+: { annotations: annotations } } },
      // [object] Additional custom annotations for Metrics service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metrics+: { service+: { annotations+: annotations } } },
      withPorts(ports): { metrics+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { metrics+: { service+: { ports+: ports } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Create ServiceMonitor Resource for scraping metrics using Prometheus Operator
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { serviceMonitor+: { enabled: enabled } } },
      // Specify honorLabels parameter to add the scrape endpoint
      //
      // Default: `false`
      withHonorLabels(honorLabels): { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } },
      // Interval at which metrics should be scraped.
      //
      // Default: `""`
      withInterval(interval): { metrics+: { serviceMonitor+: { interval: interval } } },
      // The name of the label on the target service to use as the job name in prometheus.
      //
      // Default: `""`
      withJobLabel(jobLabel): { metrics+: { serviceMonitor+: { jobLabel: jobLabel } } },
      // Additional labels that can be used so ServiceMonitor will be discovered by Prometheus
      withLabels(labels): { metrics+: { serviceMonitor+: { labels: labels } } },
      // Additional labels that can be used so ServiceMonitor will be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { serviceMonitor+: { labels+: labels } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      withMetricRelabelings(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Namespace for the ServiceMonitor Resource (defaults to the Release Namespace)
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { serviceMonitor+: { namespace: namespace } } },
      // RelabelConfigs to apply to samples before scraping
      withRelabelings(relabelings): { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // RelabelConfigs to apply to samples before scraping
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Prometheus instance selector labels
      withSelector(selector): { metrics+: { serviceMonitor+: { selector: selector } } },
      // Prometheus instance selector labels
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { metrics+: { serviceMonitor+: { selector+: selector } } },
    },
    startupProbe: {
      // Enable startupProbe on Prometheus exporter containers
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `15`
      withFailureThreshold(failureThreshold): { metrics+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { metrics+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    withContainerPorts(containerPorts): { metrics+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { metrics+: { containerPorts+: containerPorts } },
    withContainerSecurityContext(containerSecurityContext): { metrics+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { metrics+: { containerSecurityContext+: containerSecurityContext } },
    // Custom livenessProbe that overrides the default one
    withCustomLivenessProbe(customLivenessProbe): { metrics+: { customLivenessProbe: customLivenessProbe } },
    // Custom livenessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { metrics+: { customLivenessProbe+: customLivenessProbe } },
    // Custom readinessProbe that overrides the default one
    withCustomReadinessProbe(customReadinessProbe): { metrics+: { customReadinessProbe: customReadinessProbe } },
    // Custom readinessProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { metrics+: { customReadinessProbe+: customReadinessProbe } },
    // Custom startupProbe that overrides the default one
    withCustomStartupProbe(customStartupProbe): { metrics+: { customStartupProbe: customStartupProbe } },
    // Custom startupProbe that overrides the default one
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { metrics+: { customStartupProbe+: customStartupProbe } },
    // Start a sidecar prometheus exporter to expose metrics
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    withFips(fips): { metrics+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { metrics+: { fips+: fips } },
    withImage(image): { metrics+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { metrics+: { image+: image } },
    withLivenessProbe(livenessProbe): { metrics+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { metrics+: { livenessProbe+: livenessProbe } },
    // [object] Annotations for metrics exporter pod
    withPodAnnotations(podAnnotations): { metrics+: { podAnnotations: podAnnotations } },
    // [object] Annotations for metrics exporter pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { metrics+: { podAnnotations+: podAnnotations } },
    withReadinessProbe(readinessProbe): { metrics+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { metrics+: { readinessProbe+: readinessProbe } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { metrics+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { metrics+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if metrics.resources is set (metrics.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { metrics+: { resourcesPreset: resourcesPreset } },
    withService(service): { metrics+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { metrics+: { service+: service } },
    withServiceMonitor(serviceMonitor): { metrics+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metrics+: { serviceMonitor+: serviceMonitor } },
    withStartupProbe(startupProbe): { metrics+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { metrics+: { startupProbe+: startupProbe } },
  },
  multisite: {
    // Whether to enable WordPress Multisite configuration.
    //
    // Default: `false`
    withEnable(enable): { multisite+: { enable: enable } },
    // Whether to enable IP address redirection to nip.io wildcard DNS. Useful when running on an IP address with subdomain network type.
    //
    // Default: `false`
    withEnableNipIoRedirect(enableNipIoRedirect): { multisite+: { enableNipIoRedirect: enableNipIoRedirect } },
    // WordPress Multisite hostname/address. This value is mandatory when enabling Multisite mode.
    //
    // Default: `""`
    withHost(host): { multisite+: { host: host } },
    // WordPress Multisite network type to enable. Allowed values: `subfolder`, `subdirectory` or `subdomain`.
    //
    // Default: `"subdomain"`
    withNetworkType(networkType): { multisite+: { networkType: networkType } },
  },
  networkPolicy: {
    // Transforms each element using the function f.
    mapExtraEgress(f): { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } },
    // Transforms each element using the function f.
    mapExtraIngress(f): { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } },
    // Don't require server label for connections
    //
    // Default: `true`
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    // Allow the pod to access any range of port and all destinations.
    //
    // Default: `true`
    withAllowExternalEgress(allowExternalEgress): { networkPolicy+: { allowExternalEgress: allowExternalEgress } },
    // Specifies whether a NetworkPolicy should be created
    //
    // Default: `true`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraEgress(extraEgress): { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraEgressMixin(extraEgress): { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraIngress(extraIngress): { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraIngressMixin(extraIngress): { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [object] Labels to match to allow traffic from other namespaces
    withIngressNSMatchLabels(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } },
    // [object] Labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } },
  },
  nodeAffinityPreset: {
    // Transforms each element using the function f.
    mapValues(f): { nodeAffinityPreset+: { values: std.map(f, super.values) } },
    // Node label key to match. Ignored if `affinity` is set
    //
    // Default: `""`
    withKey(key): { nodeAffinityPreset+: { key: key } },
    // Node affinity preset type. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withType(type): { nodeAffinityPreset+: { type: type } },
    // Node label values to match. Ignored if `affinity` is set
    withValues(values): { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } },
    // Node label values to match. Ignored if `affinity` is set
    //
    // **Note:** This function appends passed data to existing values
    withValuesMixin(values): { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } },
  },
  pdb: {
    // Enable a Pod Disruption Budget creation
    //
    // Default: `true`
    withCreate(create): { pdb+: { create: create } },
    // Maximum number/percentage of pods that may be made unavailable. Defaults to `1` if both `pdb.minAvailable` and `pdb.maxUnavailable` are empty.
    //
    // Default: `""`
    withMaxUnavailable(maxUnavailable): { pdb+: { maxUnavailable: maxUnavailable } },
    // Minimum number/percentage of pods that should remain scheduled
    //
    // Default: `""`
    withMinAvailable(minAvailable): { pdb+: { minAvailable: minAvailable } },
  },
  persistence: {
    // Transforms each element using the function f.
    mapAccessModes(f): { persistence+: { accessModes: std.map(f, super.accessModes) } },
    // [array] Persistent Volume access modes
    withAccessModes(accessModes): { persistence+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // [array] Persistent Volume access modes
    //
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { persistence+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // Persistent Volume Claim annotations
    withAnnotations(annotations): { persistence+: { annotations: annotations } },
    // Persistent Volume Claim annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistence+: { annotations+: annotations } },
    // Custom PVC data source
    withDataSource(dataSource): { persistence+: { dataSource: dataSource } },
    // Custom PVC data source
    //
    // **Note:** This function merges passed data with existing values
    withDataSourceMixin(dataSource): { persistence+: { dataSource+: dataSource } },
    // Enable persistence using Persistent Volume Claims
    //
    // Default: `true`
    withEnabled(enabled): { persistence+: { enabled: enabled } },
    // The name of an existing PVC to use for persistence
    //
    // Default: `""`
    withExistingClaim(existingClaim): { persistence+: { existingClaim: existingClaim } },
    // Selector to match an existing Persistent Volume for WordPress data PVC
    withSelector(selector): { persistence+: { selector: selector } },
    // Selector to match an existing Persistent Volume for WordPress data PVC
    //
    // **Note:** This function merges passed data with existing values
    withSelectorMixin(selector): { persistence+: { selector+: selector } },
    // Persistent Volume size
    //
    // Default: `"10Gi"`
    withSize(size): { persistence+: { size: size } },
    // Persistent Volume storage class
    //
    // Default: `""`
    withStorageClass(storageClass): { persistence+: { storageClass: storageClass } },
  },
  podSecurityContext: {
    // Transforms each element using the function f.
    mapSupplementalGroups(f): { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } },
    // Transforms each element using the function f.
    mapSysctls(f): { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } },
    seccompProfile: {
      // Set WordPress pod's Security Context seccomp profile
      //
      // Default: `"RuntimeDefault"`
      withType(type): { podSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Enabled WordPress pods' Security Context
    //
    // Default: `true`
    withEnabled(enabled): { podSecurityContext+: { enabled: enabled } },
    // Set WordPress pod's Security Context fsGroup
    //
    // Default: `1001`
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
    // Set filesystem group change policy
    //
    // Default: `"Always"`
    withFsGroupChangePolicy(fsGroupChangePolicy): { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } },
    withSeccompProfile(seccompProfile): { podSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { podSecurityContext+: { seccompProfile+: seccompProfile } },
    // Set filesystem extra groups
    withSupplementalGroups(supplementalGroups): { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // Set filesystem extra groups
    //
    // **Note:** This function appends passed data to existing values
    withSupplementalGroupsMixin(supplementalGroups): { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // Set kernel settings using the sysctl interface
    withSysctls(sysctls): { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
    // Set kernel settings using the sysctl interface
    //
    // **Note:** This function appends passed data to existing values
    withSysctlsMixin(sysctls): { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
  },
  readinessProbe: {
    httpGet: {
      // Transforms each element using the function f.
      mapHttpHeaders(f): { readinessProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
      withHttpHeaders(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // **Note:** This function appends passed data to existing values
      withHttpHeadersMixin(httpHeaders): { readinessProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // Default: `"/wp-login.php"`
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      // Default: `"{{ .Values.wordpressScheme }}"`
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
      // Default: `"{{ .Values.wordpressScheme | upper }}"`
      withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Enable readinessProbe on WordPress containers
    //
    // Default: `true`
    withEnabled(enabled): { readinessProbe+: { enabled: enabled } },
    // Failure threshold for readinessProbe
    //
    // Default: `6`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Initial delay seconds for readinessProbe
    //
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for readinessProbe
    //
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for readinessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for readinessProbe
    //
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  secondaryIngress: {
    // Transforms each element using the function f.
    mapExtraHosts(f): { secondaryIngress+: { extraHosts: std.map(f, super.extraHosts) } },
    // Transforms each element using the function f.
    mapExtraPaths(f): { secondaryIngress+: { extraPaths: std.map(f, super.extraPaths) } },
    // Transforms each element using the function f.
    mapExtraRules(f): { secondaryIngress+: { extraRules: std.map(f, super.extraRules) } },
    // Transforms each element using the function f.
    mapExtraTls(f): { secondaryIngress+: { extraTls: std.map(f, super.extraTls) } },
    // Transforms each element using the function f.
    mapSecrets(f): { secondaryIngress+: { secrets: std.map(f, super.secrets) } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    withAnnotations(annotations): { secondaryIngress+: { annotations: annotations } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { secondaryIngress+: { annotations+: annotations } },
    // Force Ingress API version (automatically detected if not set)
    //
    // Default: `""`
    withApiVersion(apiVersion): { secondaryIngress+: { apiVersion: apiVersion } },
    // Enable ingress record generation for WordPress
    //
    // Default: `false`
    withEnabled(enabled): { secondaryIngress+: { enabled: enabled } },
    // An array with additional hostname(s) to be covered with the ingress record. The host names are templated and thus can contain other variable references.
    withExtraHosts(extraHosts): { secondaryIngress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // An array with additional hostname(s) to be covered with the ingress record. The host names are templated and thus can contain other variable references.
    //
    // **Note:** This function appends passed data to existing values
    withExtraHostsMixin(extraHosts): { secondaryIngress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // An array with additional arbitrary paths that may need to be added to the ingress under the main host
    withExtraPaths(extraPaths): { secondaryIngress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // An array with additional arbitrary paths that may need to be added to the ingress under the main host
    //
    // **Note:** This function appends passed data to existing values
    withExtraPathsMixin(extraPaths): { secondaryIngress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // Additional rules to be covered with this ingress record
    withExtraRules(extraRules): { secondaryIngress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // Additional rules to be covered with this ingress record
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { secondaryIngress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // TLS configuration for additional hostname(s) to be covered with this ingress record
    withExtraTls(extraTls): { secondaryIngress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // TLS configuration for additional hostname(s) to be covered with this ingress record
    //
    // **Note:** This function appends passed data to existing values
    withExtraTlsMixin(extraTls): { secondaryIngress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // Default host for the ingress record. The hostname is templated and thus can contain other variable references.
    //
    // Default: `"wordpress.local"`
    withHostname(hostname): { secondaryIngress+: { hostname: hostname } },
    // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
    //
    // Default: `""`
    withIngressClassName(ingressClassName): { secondaryIngress+: { ingressClassName: ingressClassName } },
    // Default path for the ingress record
    //
    // Default: `"/"`
    withPath(path): { secondaryIngress+: { path: path } },
    // Ingress path type
    //
    // Default: `"ImplementationSpecific"`
    withPathType(pathType): { secondaryIngress+: { pathType: pathType } },
    // Custom TLS certificates as secrets
    withSecrets(secrets): { secondaryIngress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } },
    // Custom TLS certificates as secrets
    //
    // **Note:** This function appends passed data to existing values
    withSecretsMixin(secrets): { secondaryIngress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } },
    // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
    //
    // Default: `false`
    withSelfSigned(selfSigned): { secondaryIngress+: { selfSigned: selfSigned } },
    // Enable TLS configuration for the host defined at `secondaryIngress.hostname` parameter
    //
    // Default: `false`
    withTls(tls): { secondaryIngress+: { tls: tls } },
    // Adds www subdomain to default cert
    //
    // Default: `false`
    withTlsWwwPrefix(tlsWwwPrefix): { secondaryIngress+: { tlsWwwPrefix: tlsWwwPrefix } },
  },
  service: {
    // Transforms each element using the function f.
    mapExtraPorts(f): { service+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    nodePorts: {
      // Node port for HTTP
      //
      // Default: `""`
      withHttp(http): { service+: { nodePorts+: { http: http } } },
      // Node port for HTTPS
      //
      // Default: `""`
      withHttps(https): { service+: { nodePorts+: { https: https } } },
    },
    ports: {
      // WordPress service HTTP port
      //
      // Default: `80`
      withHttp(http): { service+: { ports+: { http: http } } },
      // WordPress service HTTPS port
      //
      // Default: `443`
      withHttps(https): { service+: { ports+: { https: https } } },
    },
    // Additional custom annotations for WordPress service
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Additional custom annotations for WordPress service
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // WordPress service Cluster IP
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // WordPress service external traffic policy
    //
    // Default: `"Cluster"`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Extra port to expose on WordPress service
    withExtraPorts(extraPorts): { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Extra port to expose on WordPress service
    //
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Target port for HTTPS
    //
    // Default: `"https"`
    withHttpsTargetPort(httpsTargetPort): { service+: { httpsTargetPort: httpsTargetPort } },
    // WordPress service Load Balancer IP
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // WordPress service Load Balancer sources
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // WordPress service Load Balancer sources
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    withNodePorts(nodePorts): { service+: { nodePorts: nodePorts } },
    // **Note:** This function merges passed data with existing values
    withNodePortsMixin(nodePorts): { service+: { nodePorts+: nodePorts } },
    withPorts(ports): { service+: { ports: ports } },
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { service+: { ports+: ports } },
    // Control where client requests go, to the same pod or round-robin. Allowed values: `ClientIP` or `None`
    //
    // Default: `"None"`
    withSessionAffinity(sessionAffinity): { service+: { sessionAffinity: sessionAffinity } },
    // Additional settings for the sessionAffinity. Ignored if `service.sessionAffinity` is `None`
    withSessionAffinityConfig(sessionAffinityConfig): { service+: { sessionAffinityConfig: sessionAffinityConfig } },
    // Additional settings for the sessionAffinity. Ignored if `service.sessionAffinity` is `None`
    //
    // **Note:** This function merges passed data with existing values
    withSessionAffinityConfigMixin(sessionAffinityConfig): { service+: { sessionAffinityConfig+: sessionAffinityConfig } },
    // WordPress service type
    //
    // Default: `"LoadBalancer"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Additional custom annotations for the ServiceAccount
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Additional custom annotations for the ServiceAccount
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Allows auto mount of ServiceAccountToken on the serviceAccount created
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Enable creation of ServiceAccount for WordPress pod
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the ServiceAccount to use.
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  startupProbe: {
    httpGet: {
      // Transforms each element using the function f.
      mapHttpHeaders(f): { startupProbe+: { httpGet+: { httpHeaders: std.map(f, super.httpHeaders) } } },
      withHttpHeaders(httpHeaders): { startupProbe+: { httpGet+: { httpHeaders: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // **Note:** This function appends passed data to existing values
      withHttpHeadersMixin(httpHeaders): { startupProbe+: { httpGet+: { httpHeaders+: if std.isArray(v=httpHeaders) then httpHeaders else [httpHeaders] } } },
      // Default: `"/wp-login.php"`
      withPath(path): { startupProbe+: { httpGet+: { path: path } } },
      // Default: `"{{ .Values.wordpressScheme }}"`
      withPort(port): { startupProbe+: { httpGet+: { port: port } } },
      // Default: `"{{ .Values.wordpressScheme | upper }}"`
      withScheme(scheme): { startupProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Enable startupProbe on WordPress containers
    //
    // Default: `false`
    withEnabled(enabled): { startupProbe+: { enabled: enabled } },
    // Failure threshold for startupProbe
    //
    // Default: `6`
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { startupProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { startupProbe+: { httpGet+: httpGet } },
    // Initial delay seconds for startupProbe
    //
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { startupProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for startupProbe
    //
    // Default: `10`
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for startupProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { startupProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for startupProbe
    //
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { startupProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  updateStrategy: {
    // WordPress deployment strategy type
    //
    // Default: `"RollingUpdate"`
    withType(type): { updateStrategy+: { type: type } },
  },
  volumePermissions: {
    containerSecurityContext: {
      seccompProfile: {
        // seccompProfile.type for the init container
        //
        // Default: `"RuntimeDefault"`
        withType(type): { volumePermissions+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Group ID for the init container
      //
      // Default: `0`
      withRunAsGroup(runAsGroup): { volumePermissions+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // runAsNonRoot for the init container
      //
      // Default: `false`
      withRunAsNonRoot(runAsNonRoot): { volumePermissions+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // User ID for the init container
      //
      // Default: `0`
      withRunAsUser(runAsUser): { volumePermissions+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { volumePermissions+: { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { volumePermissions+: { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { volumePermissions+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { volumePermissions+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    fips: {
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { volumePermissions+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { volumePermissions+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // OS Shell + Utility image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { volumePermissions+: { image+: { digest: digest } } },
      // OS Shell + Utility image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { volumePermissions+: { image+: { pullPolicy: pullPolicy } } },
      // OS Shell + Utility image pull secrets
      withPullSecrets(pullSecrets): { volumePermissions+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // OS Shell + Utility image pull secrets
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { volumePermissions+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] OS Shell + Utility image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { volumePermissions+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/os-shell] OS Shell + Utility image repository
      //
      // Default: `"bitnami/os-shell"`
      withRepository(repository): { volumePermissions+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { volumePermissions+: { image+: { tag: tag } } },
    },
    withContainerSecurityContext(containerSecurityContext): { volumePermissions+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { volumePermissions+: { containerSecurityContext+: containerSecurityContext } },
    // Enable init container that changes the owner/group of the PV mount point to `runAsUser:fsGroup`
    //
    // Default: `false`
    withEnabled(enabled): { volumePermissions+: { enabled: enabled } },
    withFips(fips): { volumePermissions+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { volumePermissions+: { fips+: fips } },
    withImage(image): { volumePermissions+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { volumePermissions+: { image+: image } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { volumePermissions+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { volumePermissions+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if volumePermissions.resources is set (volumePermissions.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { volumePermissions+: { resourcesPreset: resourcesPreset } },
  },
  // Affinity for pod assignment
  withAffinity(affinity): { affinity: affinity },
  // Affinity for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Allow the container to be started with blank passwords
  //
  // Default: `true`
  withAllowEmptyPassword(allowEmptyPassword): { allowEmptyPassword: allowEmptyPassword },
  // Configure Apache to prohibit overriding directives with htaccess files
  //
  // Default: `false`
  withAllowOverrideNone(allowOverrideNone): { allowOverrideNone: allowOverrideNone },
  // The content for your custom httpd.conf file (advanced feature)
  //
  // Default: `""`
  withApacheConfiguration(apacheConfiguration): { apacheConfiguration: apacheConfiguration },
  // Override default container args (useful when using custom images)
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // Override default container args (useful when using custom images)
  //
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  // Mount Service Account token in pod
  //
  // Default: `false`
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  // Kubernetes Cluster Domain
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Override default container command (useful when using custom images)
  withCommand(command): { command: if std.isArray(v=command) then command else [command] },
  // Override default container command (useful when using custom images)
  //
  // **Note:** This function appends passed data to existing values
  withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Annotations to add to all deployed resources
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Annotations to add to all deployed resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Labels to add to all deployed resources
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Labels to add to all deployed resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  withContainerPorts(containerPorts): { containerPorts: containerPorts },
  // **Note:** This function merges passed data with existing values
  withContainerPortsMixin(containerPorts): { containerPorts+: containerPorts },
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // The name of an existing ConfigMap with custom htaccess rules
  //
  // Default: `""`
  withCustomHTAccessCM(customHTAccessCM): { customHTAccessCM: customHTAccessCM },
  // Custom livenessProbe that overrides the default one
  withCustomLivenessProbe(customLivenessProbe): { customLivenessProbe: customLivenessProbe },
  // Custom livenessProbe that overrides the default one
  //
  // **Note:** This function merges passed data with existing values
  withCustomLivenessProbeMixin(customLivenessProbe): { customLivenessProbe+: customLivenessProbe },
  // Custom post-init.d user scripts
  withCustomPostInitScripts(customPostInitScripts): { customPostInitScripts: customPostInitScripts },
  // Custom post-init.d user scripts
  //
  // **Note:** This function merges passed data with existing values
  withCustomPostInitScriptsMixin(customPostInitScripts): { customPostInitScripts+: customPostInitScripts },
  // Custom readinessProbe that overrides the default one
  withCustomReadinessProbe(customReadinessProbe): { customReadinessProbe: customReadinessProbe },
  // Custom readinessProbe that overrides the default one
  //
  // **Note:** This function merges passed data with existing values
  withCustomReadinessProbeMixin(customReadinessProbe): { customReadinessProbe+: customReadinessProbe },
  // Custom startupProbe that overrides the default one
  withCustomStartupProbe(customStartupProbe): { customStartupProbe: customStartupProbe },
  // Custom startupProbe that overrides the default one
  //
  // **Note:** This function merges passed data with existing values
  withCustomStartupProbeMixin(customStartupProbe): { customStartupProbe+: customStartupProbe },
  withDiagnosticMode(diagnosticMode): { diagnosticMode: diagnosticMode },
  // **Note:** This function merges passed data with existing values
  withDiagnosticModeMixin(diagnosticMode): { diagnosticMode+: diagnosticMode },
  // Whether information about services should be injected into pod's environment variable
  //
  // Default: `true`
  withEnableServiceLinks(enableServiceLinks): { enableServiceLinks: enableServiceLinks },
  // The name of an existing secret with your custom httpd.conf file (advanced feature)
  //
  // Default: `""`
  withExistingApacheConfigurationConfigMap(existingApacheConfigurationConfigMap): { existingApacheConfigurationConfigMap: existingApacheConfigurationConfigMap },
  // Name of existing secret containing WordPress credentials
  //
  // Default: `""`
  withExistingSecret(existingSecret): { existingSecret: existingSecret },
  // The name of an existing secret with your custom wp-config.php file (advanced feature)
  //
  // Default: `""`
  withExistingWordPressConfigurationSecret(existingWordPressConfigurationSecret): { existingWordPressConfigurationSecret: existingWordPressConfigurationSecret },
  withExternalCache(externalCache): { externalCache: externalCache },
  // **Note:** This function merges passed data with existing values
  withExternalCacheMixin(externalCache): { externalCache+: externalCache },
  withExternalDatabase(externalDatabase): { externalDatabase: externalDatabase },
  // **Note:** This function merges passed data with existing values
  withExternalDatabaseMixin(externalDatabase): { externalDatabase+: externalDatabase },
  // Optionally specify extra list of additional ports for WordPress container(s)
  withExtraContainerPorts(extraContainerPorts): { extraContainerPorts: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] },
  // Optionally specify extra list of additional ports for WordPress container(s)
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainerPortsMixin(extraContainerPorts): { extraContainerPorts+: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] },
  // Array of extra objects to deploy with the release
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array of extra objects to deploy with the release
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Array with extra environment variables to add to the WordPress container
  withExtraEnvVars(extraEnvVars): { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] },
  // Name of existing ConfigMap containing extra env vars
  //
  // Default: `""`
  withExtraEnvVarsCM(extraEnvVarsCM): { extraEnvVarsCM: extraEnvVarsCM },
  // Array with extra environment variables to add to the WordPress container
  //
  // **Note:** This function appends passed data to existing values
  withExtraEnvVarsMixin(extraEnvVars): { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] },
  // Name of existing Secret containing extra env vars
  //
  // Default: `""`
  withExtraEnvVarsSecret(extraEnvVarsSecret): { extraEnvVarsSecret: extraEnvVarsSecret },
  // Optionally specify extra list of additional volumeMounts for WordPress container(s)
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Optionally specify extra list of additional volumeMounts for WordPress container(s)
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Optionally specify extra list of additional volumes for WordPress pods
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Optionally specify extra list of additional volumes for WordPress pods
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  withFips(fips): { fips: fips },
  // **Note:** This function merges passed data with existing values
  withFipsMixin(fips): { fips+: fips },
  // String to fully override common.names.fullname template
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // [array] WordPress pod host aliases
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // [array] WordPress pod host aliases
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Persist custom changes on htaccess files
  //
  // Default: `false`
  withHtaccessPersistenceEnabled(htaccessPersistenceEnabled): { htaccessPersistenceEnabled: htaccessPersistenceEnabled },
  withHttpRoute(httpRoute): { httpRoute: httpRoute },
  // **Note:** This function merges passed data with existing values
  withHttpRouteMixin(httpRoute): { httpRoute+: httpRoute },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Add additional init containers to the WordPress pods
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Add additional init containers to the WordPress pods
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Override Kubernetes version
  //
  // Default: `""`
  withKubeVersion(kubeVersion): { kubeVersion: kubeVersion },
  // for the WordPress container(s) to automate configuration before or after startup
  withLifecycleHooks(lifecycleHooks): { lifecycleHooks: lifecycleHooks },
  // for the WordPress container(s) to automate configuration before or after startup
  //
  // **Note:** This function merges passed data with existing values
  withLifecycleHooksMixin(lifecycleHooks): { lifecycleHooks+: lifecycleHooks },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  withMariadb(mariadb): { mariadb: mariadb },
  // **Note:** This function merges passed data with existing values
  withMariadbMixin(mariadb): { mariadb+: mariadb },
  withMemcached(memcached): { memcached: memcached },
  // **Note:** This function merges passed data with existing values
  withMemcachedMixin(memcached): { memcached+: memcached },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  withMultisite(multisite): { multisite: multisite },
  // **Note:** This function merges passed data with existing values
  withMultisiteMixin(multisite): { multisite+: multisite },
  // String to partially override common.names.fullname template (will maintain the release name)
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withNodeAffinityPreset(nodeAffinityPreset): { nodeAffinityPreset: nodeAffinityPreset },
  // **Note:** This function merges passed data with existing values
  withNodeAffinityPresetMixin(nodeAffinityPreset): { nodeAffinityPreset+: nodeAffinityPreset },
  // Node labels for pod assignment
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // Allow overriding the database settings persisted in wp-config.php
  //
  // Default: `false`
  withOverrideDatabaseSettings(overrideDatabaseSettings): { overrideDatabaseSettings: overrideDatabaseSettings },
  withPdb(pdb): { pdb: pdb },
  // **Note:** This function merges passed data with existing values
  withPdbMixin(pdb): { pdb+: pdb },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  // Pod affinity preset. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
  //
  // Default: `""`
  withPodAffinityPreset(podAffinityPreset): { podAffinityPreset: podAffinityPreset },
  // Annotations for WordPress pods
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations for WordPress pods
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Pod anti-affinity preset. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
  //
  // Default: `"soft"`
  withPodAntiAffinityPreset(podAntiAffinityPreset): { podAntiAffinityPreset: podAntiAffinityPreset },
  // Extra labels for WordPress pods
  withPodLabels(podLabels): { podLabels: podLabels },
  // Extra labels for WordPress pods
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // Name of the existing priority class to be used by WordPress pods, priority class needs to be created beforehand
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Number of WordPress replicas to deploy
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
  withResources(resources): { resources: resources },
  // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if resources is set (resources is recommended for production).
  //
  // Default: `"micro"`
  withResourcesPreset(resourcesPreset): { resourcesPreset: resourcesPreset },
  // Name of the runtime class to be used by pod(s)
  //
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  // Alternate scheduler
  //
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  withSecondaryIngress(secondaryIngress): { secondaryIngress: secondaryIngress },
  // **Note:** This function merges passed data with existing values
  withSecondaryIngressMixin(secondaryIngress): { secondaryIngress+: secondaryIngress },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Add additional sidecar containers to the WordPress pod
  withSidecars(sidecars): { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  // Add additional sidecar containers to the WordPress pod
  //
  // **Note:** This function appends passed data to existing values
  withSidecarsMixin(sidecars): { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  // The name of an existing secret with SMTP credentials
  //
  // Default: `""`
  withSmtpExistingSecret(smtpExistingSecret): { smtpExistingSecret: smtpExistingSecret },
  // SMTP from email (default is `smtpUser`)
  //
  // Default: `""`
  withSmtpFromEmail(smtpFromEmail): { smtpFromEmail: smtpFromEmail },
  // SMTP from name  (default is `wordpressFirstName` and `wordpressLastName`)
  //
  // Default: `""`
  withSmtpFromName(smtpFromName): { smtpFromName: smtpFromName },
  // SMTP server host
  //
  // Default: `""`
  withSmtpHost(smtpHost): { smtpHost: smtpHost },
  // SMTP user password
  //
  // Default: `""`
  withSmtpPassword(smtpPassword): { smtpPassword: smtpPassword },
  // SMTP server port
  //
  // Default: `""`
  withSmtpPort(smtpPort): { smtpPort: smtpPort },
  // SMTP protocol
  //
  // Default: `""`
  withSmtpProtocol(smtpProtocol): { smtpProtocol: smtpProtocol },
  // SMTP username
  //
  // Default: `""`
  withSmtpUser(smtpUser): { smtpUser: smtpUser },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  // In seconds, time given to the WordPress pod to terminate gracefully
  //
  // Default: `""`
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  // Tolerations for pod assignment
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for pod assignment
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology Spread Constraints for pod assignment spread across your cluster among failure-domains. Evaluated as a template
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Topology Spread Constraints for pod assignment spread across your cluster among failure-domains. Evaluated as a template
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
  // Mount credentials as files instead of using environment variables
  //
  // Default: `true`
  withUsePasswordFiles(usePasswordFiles): { usePasswordFiles: usePasswordFiles },
  withVolumePermissions(volumePermissions): { volumePermissions: volumePermissions },
  // **Note:** This function merges passed data with existing values
  withVolumePermissionsMixin(volumePermissions): { volumePermissions+: volumePermissions },
  // Blog name
  //
  // Default: `"User's Blog!"`
  withWordpressBlogName(wordpressBlogName): { wordpressBlogName: wordpressBlogName },
  // The content for your custom wp-config.php file (advanced feature)
  //
  // Default: `""`
  withWordpressConfiguration(wordpressConfiguration): { wordpressConfiguration: wordpressConfiguration },
  // Enable W3 Total Cache plugin and configure cache settings
  //
  // Default: `false`
  withWordpressConfigureCache(wordpressConfigureCache): { wordpressConfigureCache: wordpressConfigureCache },
  // WordPress user email
  //
  // Default: `"user@example.com"`
  withWordpressEmail(wordpressEmail): { wordpressEmail: wordpressEmail },
  // Add extra content to the default wp-config.php file
  //
  // Default: `""`
  withWordpressExtraConfigContent(wordpressExtraConfigContent): { wordpressExtraConfigContent: wordpressExtraConfigContent },
  // WordPress user first name
  //
  // Default: `"FirstName"`
  withWordpressFirstName(wordpressFirstName): { wordpressFirstName: wordpressFirstName },
  // Hostname to use to generate WordPress URLs
  //
  // Default: `""`
  withWordpressHost(wordpressHost): { wordpressHost: wordpressHost },
  // WordPress user last name
  //
  // Default: `"LastName"`
  withWordpressLastName(wordpressLastName): { wordpressLastName: wordpressLastName },
  // WordPress user password
  //
  // Default: `""`
  withWordpressPassword(wordpressPassword): { wordpressPassword: wordpressPassword },
  // Array of plugins to install and activate. Can be specified as `all` or `none`.
  //
  // Default: `"none"`
  withWordpressPlugins(wordpressPlugins): { wordpressPlugins: wordpressPlugins },
  // Scheme to use to generate WordPress URLs
  //
  // Default: `"http"`
  withWordpressScheme(wordpressScheme): { wordpressScheme: wordpressScheme },
  // Skip wizard installation
  //
  // Default: `false`
  withWordpressSkipInstall(wordpressSkipInstall): { wordpressSkipInstall: wordpressSkipInstall },
  // Prefix to use for WordPress database tables
  //
  // Default: `"wp_"`
  withWordpressTablePrefix(wordpressTablePrefix): { wordpressTablePrefix: wordpressTablePrefix },
  // WordPress username
  //
  // Default: `"user"`
  withWordpressUsername(wordpressUsername): { wordpressUsername: wordpressUsername },
}

package org.bas.sevilla.service;

import com.azure.identity.ClientSecretCredential;
import com.azure.identity.ClientSecretCredentialBuilder;
import com.microsoft.graph.serviceclient.GraphServiceClient;

public class SharePointConfig {
    // Valores obtenidos del Portal de Azure (App Registration)
    public static final String CLIENT_ID = "";
    public static final String TENANT_ID = "";
    public static final String CLIENT_SECRET = "";
    
    // El Site ID suele tener este formato: dominio.sharepoint.com,GUID-SITIO,GUID-WEB
    public static final String SITE_ID = "bancodealimentosdsevilla.sharepoint.com,1303699d-e35c-4f5e-85ff-43031f937830,3662b347-d88c-4e98-a3c4-ef2fcb811bee";
    
    // IDs de las listas (puedes usar el nombre de la lista o su GUID)
    public static final String LIST_ENTIDADES = "MENT-ENTIDADES";
    public static final String LIST_USUARIOS = "WENT-USUARIOS";
    public static final String LIST_SOLICITANTES = "WENT-SOLICITANTES";
    public static final String LIST_BENEFICIARIOS = "WENT-BENEFICIARIOS";
    private static GraphServiceClient graphClient = null;

    /**
     * Devuelve el cliente de Microsoft Graph. 
     * Implementa un patrón Singleton sencillo para no recrear el cliente en cada petición.
     */
    public static GraphServiceClient getGraphClient() {
        if (graphClient == null) {
            // 1. Configuramos las credenciales
            final ClientSecretCredential credential = new ClientSecretCredentialBuilder()
                .tenantId(TENANT_ID)
                .clientId(CLIENT_ID)
                .clientSecret(CLIENT_SECRET)
                .build();

            // 2. Definimos los Scopes (para Graph API suele ser este por defecto)
            final String[] scopes = new String[] {"https://graph.microsoft.com/.default"};

            // 3. Instanciamos el cliente
            graphClient = new GraphServiceClient(credential, scopes);
        }
        return graphClient;
    }
}
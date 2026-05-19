package org.bas.sevilla.service;

import com.microsoft.graph.models.*;
import com.microsoft.graph.serviceclient.GraphServiceClient;
import com.microsoft.graph.models.ListItemCollectionResponse;
import org.bas.sevilla.model.*;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class SharePointService {

    private GraphServiceClient getClient() {
        return SharePointConfig.getGraphClient();
    }

    // ==========================================
    // 1. MÓDULO: USUARIOS / LOGIN / SEGURIDAD
    // ==========================================
    
    public Usuario validarUsuario(String email, String password) {
        try {
            String hashPassword = hashSHA256(password);
            ListItemCollectionResponse response = getClient().sites()
                    .bySiteId(SharePointConfig.SITE_ID)
                    .lists()
                    .byListId(SharePointConfig.LIST_USUARIOS)
                    .items()
                    .get(config -> {
                        config.queryParameters.expand = new String[]{"fields"};
                        config.queryParameters.filter = "fields/Title eq '" + email + "' and fields/PASSWORD eq '" + hashPassword + "'";
                    });

            if (response != null && response.getValue() != null && !response.getValue().isEmpty()) {
                ListItem item = response.getValue().get(0);
                Map<String, Object> fields = item.getFields().getAdditionalData();
                
                Usuario u = new Usuario();
                u.setId(item.getId());
                u.setEmail(email);
                u.setNombre(fields.get("NOMBRE") != null ? String.valueOf(fields.get("NOMBRE")) : "");
                u.setRol(fields.get("ROL") != null ? String.valueOf(fields.get("ROL")) : "");
                u.setEntidadesRestringidas(fields.get("CODBAS") != null ? String.valueOf(fields.get("CODBAS")) : null);
                return u;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Usuario> obtenerTodosUsuarios() throws Exception {
        List<Usuario> lista = new ArrayList<>();
        ListItemCollectionResponse response = getClient().sites()
                .bySiteId(SharePointConfig.SITE_ID)
                .lists()
                .byListId(SharePointConfig.LIST_USUARIOS)
                .items()
                .get(config -> {
                    config.queryParameters.expand = new String[]{"fields"};
                });

        if (response != null && response.getValue() != null) {
            for (ListItem item : response.getValue()) {
                Map<String, Object> fields = item.getFields().getAdditionalData();
                Usuario u = new Usuario();
                u.setId(item.getId());
                u.setEmail(fields.get("Title") != null ? String.valueOf(fields.get("Title")) : "");
                u.setNombre(fields.get("NOMBRE") != null ? String.valueOf(fields.get("NOMBRE")) : "");
                u.setRol(fields.get("ROL") != null ? String.valueOf(fields.get("ROL")) : "");
                u.setEntidadesRestringidas(fields.get("CODBAS") != null ? String.valueOf(fields.get("CODBAS")) : "");
                lista.add(u);
            }
        }
        return lista;
    }

    public void crearUsuario(Usuario u) throws Exception {
        FieldValueSet fields = new FieldValueSet();
        Map<String, Object> data = new HashMap<>();
        data.put("Title", u.getEmail() != null ? u.getEmail() : u.getUsername());
        data.put("NOMBRE", u.getNombre());
        data.put("ROL", u.getRol());
        data.put("CODBAS", u.getEntidadesRestringidas());
        if (u.getPassword() != null) {
            data.put("PASSWORD", hashSHA256(u.getPassword()));
        }
        fields.setAdditionalData(data);
        ListItem item = new ListItem();
        item.setFields(fields);
        getClient().sites().bySiteId(SharePointConfig.SITE_ID).lists().byListId(SharePointConfig.LIST_USUARIOS).items().post(item);
    }

    public void actualizarUsuario(Usuario u) throws Exception {
        FieldValueSet fields = new FieldValueSet();
        Map<String, Object> data = new HashMap<>();
        data.put("NOMBRE", u.getNombre());
        data.put("ROL", u.getRol());
        data.put("CODBAS", u.getEntidadesRestringidas());
        
        if (u.getPassword() != null && !u.getPassword().trim().isEmpty()) {
            data.put("PASSWORD", hashSHA256(u.getPassword()));
        }

        fields.setAdditionalData(data);
        getClient().sites().bySiteId(SharePointConfig.SITE_ID)
                .lists().byListId(SharePointConfig.LIST_USUARIOS)
                .items().byListItemId(u.getId())
                .fields().patch(fields);
    }

    public void eliminarUsuario(String idUser) throws Exception {
        getClient().sites()
                .bySiteId(SharePointConfig.SITE_ID)
                .lists()
                .byListId(SharePointConfig.LIST_USUARIOS)
                .items()
                .byListItemId(idUser)
                .delete();
    }

    public String hashSHA256(String base) throws NoSuchAlgorithmException {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        byte[] hash = digest.digest(base.getBytes());
        StringBuilder hexString = new StringBuilder();
        for (byte b : hash) {
            String hex = Integer.toHexString(0xff & b);
            if (hex.length() == 1) hexString.append('0');
            hexString.append(hex);
        }
        return hexString.toString();
    }

    // ==========================================
    // 2. MÓDULO: ENTIDADES
    // ==========================================
    
    public List<Entidad> obtenerEntidades(String restricciones) {
        List<Entidad> lista = new ArrayList<>();
        try {
            ListItemCollectionResponse response = getClient().sites()
                    .bySiteId(SharePointConfig.SITE_ID)
                    .lists()
                    .byListId(SharePointConfig.LIST_ENTIDADES)
                    .items()
                    .get(config -> {
                        config.queryParameters.expand = new String[]{"fields"};
                        if (restricciones != null && !restricciones.isEmpty() && !"null".equals(restricciones)) {
                            config.queryParameters.filter = "fields/Title eq '" + restricciones + "'";
                        }
                    });
            if (response != null && response.getValue() != null) {
                for (ListItem item : response.getValue()) {
                    Map<String, Object> fields = item.getFields().getAdditionalData();
                    Entidad e = new Entidad();
                    e.setId(item.getId());
                    e.setCodigo(String.valueOf(fields.get("Title")));
                    e.setNombre(fields.get("MENTNOMBRE") != null ? String.valueOf(fields.get("MENTNOMBRE")) : "");
                    lista.add(e);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    // ==========================================
    // 3. MÓDULO: SOLICITANTES
    // ==========================================
    
    public List<Solicitante> obtenerSolicitantes(String restricciones) {
        List<Solicitante> lista = new ArrayList<>();
        try {
            ListItemCollectionResponse response = getClient().sites()
                    .bySiteId(SharePointConfig.SITE_ID)
                    .lists()
                    .byListId(SharePointConfig.LIST_SOLICITANTES)
                    .items()
                    .get(config -> {
                        config.queryParameters.expand = new String[]{"fields"};
                        if (restricciones != null && !restricciones.isEmpty() && !"null".equals(restricciones)) {
                            config.queryParameters.filter = "fields/CODBAS eq '" + restricciones + "'";
                        }
                    });
            if (response != null && response.getValue() != null) {
                for (ListItem item : response.getValue()) {
                    Map<String, Object> fields = item.getFields().getAdditionalData();
                    Solicitante s = new Solicitante();
                    s.setId(item.getId());
                    s.setDni(String.valueOf(fields.get("Title")));
                    s.setNombre(String.valueOf(fields.get("SOLNOMBRE")));
                    if (fields.get("SOLEDAD") != null) {
                        s.setEdad((int) Double.parseDouble(fields.get("SOLEDAD").toString()));
                    } else { s.setEdad(0); }
                    s.setNacionalidad(String.valueOf(fields.get("SOLNACIONALIDAD")));
                    s.setIdEntidad(fields.get("CODBAS") != null ? String.valueOf(fields.get("CODBAS")) : "");
                    if (fields.get("SOLFECHABAJA") != null) {
                        s.setFechaBaja(LocalDate.parse(fields.get("SOLFECHABAJA").toString().substring(0,10)));
                    }
                    s.setSituacion(fields.get("SOLSITUACION") != null ? String.valueOf(fields.get("SOLSITUACION")) : "regular");
                    lista.add(s);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    public Solicitante obtenerSolicitantePorId(String id) {
        try {
            ListItem item = getClient().sites()
                    .bySiteId(SharePointConfig.SITE_ID)
                    .lists()
                    .byListId(SharePointConfig.LIST_SOLICITANTES)
                    .items()
                    .byListItemId(id)
                    .get(config -> {
                        config.queryParameters.expand = new String[]{"fields"};
                    });

            if (item != null && item.getFields() != null) {
                Map<String, Object> fields = item.getFields().getAdditionalData();
                Solicitante s = new Solicitante();
                s.setId(item.getId());
                s.setDni(fields.get("Title") != null ? String.valueOf(fields.get("Title")) : "");
                s.setNombre(fields.get("SOLNOMBRE") != null ? String.valueOf(fields.get("SOLNOMBRE")) : "");
                if (fields.get("SOLEDAD") != null) {
                    s.setEdad((int) Double.parseDouble(fields.get("SOLEDAD").toString()));
                }
                s.setNacionalidad(fields.get("SOLNACIONALIDAD") != null ? String.valueOf(fields.get("SOLNACIONALIDAD")) : "");
                s.setIdEntidad(fields.get("CODBAS") != null ? String.valueOf(fields.get("CODBAS")) : "");
                s.setSituacion(fields.get("SOLSITUACION") != null ? String.valueOf(fields.get("SOLSITUACION")) : "regular");
                if (fields.get("SOLFECHABAJA") != null) {
                    s.setFechaBaja(LocalDate.parse(fields.get("SOLFECHABAJA").toString().substring(0, 10)));
                }
                return s;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public void crearSolicitante(Solicitante s) throws Exception {
        FieldValueSet fields = new FieldValueSet();
        Map<String, Object> data = new HashMap<>();
        data.put("Title", s.getDni());
        data.put("SOLNOMBRE", s.getNombre());
        data.put("SOLEDAD", s.getEdad());
        data.put("SOLNACIONALIDAD", s.getNacionalidad());
        data.put("CODBAS", s.getIdEntidad());
        data.put("SOLSITUACION", s.getSituacion());
        fields.setAdditionalData(data);
        ListItem item = new ListItem();
        item.setFields(fields);
        getClient().sites().bySiteId(SharePointConfig.SITE_ID).lists().byListId(SharePointConfig.LIST_SOLICITANTES).items().post(item);
    }

    public void actualizarSolicitante(Solicitante s, String estado) throws Exception {
        FieldValueSet fields = new FieldValueSet();
        Map<String, Object> data = new HashMap<>();
        data.put("SOLNOMBRE", s.getNombre());
        data.put("SOLEDAD", s.getEdad());
        data.put("SOLNACIONALIDAD", s.getNacionalidad());
        data.put("CODBAS", s.getIdEntidad());
        data.put("SOLSITUACION", s.getSituacion());
        if ("BAJA".equals(estado)) {
            data.put("SOLFECHABAJA", LocalDate.now().toString());
        } else {
            data.put("SOLFECHABAJA", null);
        }
        fields.setAdditionalData(data);
        getClient().sites().bySiteId(SharePointConfig.SITE_ID).lists().byListId(SharePointConfig.LIST_SOLICITANTES).items().byListItemId(s.getId()).fields().patch(fields);
    }

    // ==========================================
    // 4. MÓDULO: BENEFICIARIOS
    // ==========================================
    
    public List<Beneficiario> obtenerBeneficiariosPorSolicitante(String idSolicitante) {
        List<Beneficiario> lista = new ArrayList<>();
        try {
            ListItemCollectionResponse response = getClient().sites()
                    .bySiteId(SharePointConfig.SITE_ID)
                    .lists()
                    .byListId(SharePointConfig.LIST_BENEFICIARIOS)
                    .items()
                    .get(config -> {
                        config.queryParameters.expand = new String[]{"fields"};
                        config.queryParameters.filter = "fields/BENSOLID eq '" + idSolicitante + "'";
                    });

            if (response != null && response.getValue() != null) {
                for (ListItem item : response.getValue()) {
                    Map<String, Object> fields = item.getFields().getAdditionalData();
                    Beneficiario b = new Beneficiario();
                    b.setId(item.getId());
                    b.setDni(fields.get("Title") != null ? String.valueOf(fields.get("Title")) : ""); 
                    b.setNombre(fields.get("BENNOMBRE") != null ? String.valueOf(fields.get("BENNOMBRE")) : "");
                    b.setRelacion(fields.get("BENRELACION") != null ? String.valueOf(fields.get("BENRELACION")) : "");
                    b.setSexo(fields.get("BENSEXO") != null ? String.valueOf(fields.get("BENSEXO")) : "");
                    if (fields.get("BENFECHANACIMIENTO") != null) {
                        b.setFechaNacimiento(LocalDate.parse(fields.get("BENFECHANACIMIENTO").toString().substring(0, 10)));
                    }
                    b.setSituacion(fields.get("BENSITUACION") != null ? String.valueOf(fields.get("BENSITUACION")) : "regular");
                    b.setIdSolicitante(idSolicitante);
                    lista.add(b);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return lista;
    }

    public void crearBeneficiario(Beneficiario b) throws Exception {
        FieldValueSet fields = new FieldValueSet();
        Map<String, Object> data = new HashMap<>();
        data.put("Title", b.getDni());
        data.put("BENNOMBRE", b.getNombre());
        data.put("BENRELACION", b.getRelacion());
        data.put("BENSEXO", b.getSexo());
        data.put("BENFECHANACIMIENTO", b.getFechaNacimiento().toString());
        data.put("BENSOLID", b.getIdSolicitante());
        data.put("BENSITUACION", b.getSituacion());
        fields.setAdditionalData(data);
        ListItem item = new ListItem();
        item.setFields(fields);
        getClient().sites().bySiteId(SharePointConfig.SITE_ID).lists().byListId(SharePointConfig.LIST_BENEFICIARIOS).items().post(item);
    }

    public void actualizarBeneficiario(Beneficiario b) throws Exception {
        FieldValueSet fields = new FieldValueSet();
        Map<String, Object> data = new HashMap<>();
        data.put("Title", b.getDni());
        data.put("BENNOMBRE", b.getNombre());
        data.put("BENRELACION", b.getRelacion());
        data.put("BENSEXO", b.getSexo());
        data.put("BENSITUACION", b.getSituacion());
        if (b.getFechaNacimiento() != null) {
            data.put("BENFECHANACIMIENTO", b.getFechaNacimiento().toString());
        }
        fields.setAdditionalData(data);
        getClient().sites().bySiteId(SharePointConfig.SITE_ID).lists().byListId(SharePointConfig.LIST_BENEFICIARIOS).items().byListItemId(b.getId()).fields().patch(fields);
    }

    public void eliminarBeneficiario(String idBen) throws Exception {
        getClient().sites().bySiteId(SharePointConfig.SITE_ID).lists().byListId(SharePointConfig.LIST_BENEFICIARIOS).items().byListItemId(idBen).delete();
    }
}
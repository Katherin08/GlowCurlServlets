<%@ page contentType="text/html;charset=UTF-8" import="java.util.*,com.glowcurl.Cliente" %>
<%!
  String h(String x) {
    return x == null ? "" : x.replace("&", "&amp;")
                             .replace("<", "&lt;")
                             .replace(">", "&gt;")
                             .replace("\"", "&quot;")
                             .replace("'", "&#39;");
  }
%>
<%
  Cliente e = (Cliente) request.getAttribute("editar");
  List<Cliente> lista = (List<Cliente>) request.getAttribute("clientes");
  if (lista == null) lista = Collections.emptyList();
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Glow Curl | Gestión de Clientes</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/estilos.css">
</head>
<body>
  <aside>
    <div class="brand">
      Glow Curl
      <span>STUDIO · ADMIN</span>
    </div>
    <nav>
      <a href="clientes">◈ &nbsp; Gestión de clientes</a>
    </nav>
    <small>Panel administrativo<br>Glow Curl App</small>
  </aside>

  <header>
    Administración <small>/ Clientes</small>
  </header>

  <main>
    <div class="page-head">
      <h1>Gestión de clientes</h1>
      <p>Organiza la información y el perfil capilar de tus clientes en un solo lugar.</p>
    </div>

    <% if (request.getAttribute("error") != null) { %>
      <div class="error" role="alert"><%=h((String) request.getAttribute("error"))%></div>
    <% } else if ("1".equals(request.getParameter("ok"))) { %>
      <div class="ok" role="status">Operación realizada correctamente.</div>
    <% } %>

    <div class="stats">
      <article>
        <small>Total de clientes</small>
        <strong><%=lista.size()%></strong>
      </article>
      <article>
        <small>Cabello rizado</small>
        <strong><%=lista.stream().filter(c -> "Rizado".equals(c.cabello())).count()%></strong>
      </article>
      <article>
        <small>Cabello ondulado</small>
        <strong><%=lista.stream().filter(c -> "Ondulado".equals(c.cabello())).count()%></strong>
      </article>
      <article>
        <small>Cabello afro</small>
        <strong><%=lista.stream().filter(c -> "Afro".equals(c.cabello())).count()%></strong>
      </article>
    </div>

    <section>
      <h2><%=e == null ? "Registrar nuevo cliente" : "Editar cliente"%></h2>
      <form method="post" action="clientes" class="form">
        <input type="hidden" name="id" value="<%=e == null ? 0 : e.id()%>">

        <label>
          Nombre completo
          <input name="nombre" placeholder="Ej. Camila Restrepo" required value="<%=h(e == null ? "" : e.nombre())%>">
        </label>

        <label>
          Correo electrónico
          <input type="email" name="correo" placeholder="camila@correo.com" required value="<%=h(e == null ? "" : e.correo())%>">
        </label>

        <label>
          Teléfono
          <input name="telefono" placeholder="Ej. 300 123 4567" required value="<%=h(e == null ? "" : e.telefono())%>">
        </label>

        <label>
          Tipo de cabello
          <select name="cabello" required>
            <% for (String p : List.of("Ondulado", "Rizado", "Afro", "Liso")) { %>
              <option value="<%=p%>" <%=e != null && p.equals(e.cabello()) ? "selected" : ""%>><%=p%></option>
            <% } %>
          </select>
        </label>

        <div class="form-actions">
          <button type="submit"><%=e == null ? "Guardar cliente" : "Actualizar cliente"%></button>
          <% if (e != null) { %>
            <a href="clientes" class="btn-cancel">Cancelar edición</a>
          <% } %>
        </div>
      </form>
    </section>

    <section>
      <h2>Clientes registrados (<%=lista.size()%>)</h2>

      <div class="filters">
        <input id="buscar" placeholder="Buscar por nombre, correo o teléfono..." aria-label="Buscar clientes">
        <select id="filtro" aria-label="Filtrar cabello">
          <option value="">Todos los tipos de cabello</option>
          <option value="Ondulado">Ondulado</option>
          <option value="Rizado">Rizado</option>
          <option value="Afro">Afro</option>
          <option value="Liso">Liso</option>
        </select>
      </div>

      <div class="scroll">
        <table>
          <thead>
            <tr>
              <th>Nombre</th>
              <th>Correo</th>
              <th>Teléfono</th>
              <th>Tipo de cabello</th>
              <th>Acciones</th>
            </tr>
          </thead>
          <tbody>
            <% for (Cliente c : lista) { %>
              <tr class="cliente" data-cabello="<%=h(c.cabello())%>">
                <td><strong><%=h(c.nombre())%></strong></td>
                <td><%=h(c.correo())%></td>
                <td><%=h(c.telefono())%></td>
                <td><span class="badge badge-<%=h(c.cabello())%>"><%=h(c.cabello())%></span></td>
                <td>
                  <div class="actions-cell">
                    <a href="clientes?id=<%=c.id()%>" class="btn-edit">Editar</a>
                    <form method="post" action="clientes" class="inline" onsubmit="return confirm('¿Deseas eliminar este cliente?')">
                      <input type="hidden" name="id" value="<%=c.id()%>">
                      <button type="submit" class="delete" name="accion" value="eliminar">Eliminar</button>
                    </form>
                  </div>
                </td>
              </tr>
            <% } %>
            <% if (lista.isEmpty()) { %>
              <tr>
                <td colspan="5" class="empty-state">Aún no hay clientes registrados. Completa el formulario superior para agregar el primero.</td>
              </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </section>
  </main>

  <script>
    const buscar = document.querySelector('#buscar');
    const filtro = document.querySelector('#filtro');

    function filtrar() {
      const q = buscar.value.toLowerCase().trim();
      const tipo = filtro.value;
      document.querySelectorAll('tr.cliente').forEach(r => {
        const coincideTexto = r.textContent.toLowerCase().includes(q);
        const coincideTipo = !tipo || r.dataset.cabello === tipo;
        r.hidden = !(coincideTexto && coincideTipo);
      });
    }

    buscar.addEventListener('input', filtrar);
    filtro.addEventListener('change', filtrar);
  </script>
</body>
</html>

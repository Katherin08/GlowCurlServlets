package com.glowcurl;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.util.*;
@WebServlet("/clientes")
public class ClienteServlet extends HttpServlet {
 private final Map<Integer,Cliente> datos=new LinkedHashMap<>();
 private int siguiente=1;
 private final java.nio.file.Path archivo=java.nio.file.Path.of(System.getProperty("user.home"),".glowcurl","clientes.tsv");
 private String cod(String x){return Base64.getEncoder().encodeToString(x.getBytes(java.nio.charset.StandardCharsets.UTF_8));}
 private String dec(String x){return new String(Base64.getDecoder().decode(x),java.nio.charset.StandardCharsets.UTF_8);}
 @Override public void init() throws ServletException {
  try {if(java.nio.file.Files.exists(archivo)) for(String linea:java.nio.file.Files.readAllLines(archivo)){String[] a=linea.split("\\t",-1);int k=Integer.parseInt(a[0]);datos.put(k,new Cliente(k,dec(a[1]),dec(a[2]),dec(a[3]),dec(a[4])));siguiente=Math.max(siguiente,k+1);}}catch(Exception ex){throw new ServletException("No se pudo leer el archivo de clientes",ex);}
 }
 private void guardar() throws IOException {
  java.nio.file.Files.createDirectories(archivo.getParent());
  var tmp=java.nio.file.Files.createTempFile(archivo.getParent(),"clientes-",".tmp");
  var lineas=new ArrayList<String>(); for(Cliente c:datos.values())lineas.add(c.id()+"\t"+cod(c.nombre())+"\t"+cod(c.correo())+"\t"+cod(c.telefono())+"\t"+cod(c.cabello()));
  java.nio.file.Files.write(tmp,lineas);java.nio.file.Files.move(tmp,archivo,java.nio.file.StandardCopyOption.REPLACE_EXISTING,java.nio.file.StandardCopyOption.ATOMIC_MOVE);
 }
 protected synchronized void doGet(HttpServletRequest r,HttpServletResponse s)throws ServletException,IOException{
 r.setAttribute("clientes",new ArrayList<>(datos.values()));
 r.setAttribute("editar",datos.get(id(r)));
 r.getRequestDispatcher("/WEB-INF/clientes.jsp").forward(r,s);
 }
 private int id(HttpServletRequest r){try{return Integer.parseInt(r.getParameter("id"));}catch(Exception e){return 0;}}
 private String campo(HttpServletRequest r,String n){return Objects.toString(r.getParameter(n),"").trim();}
 protected synchronized void doPost(HttpServletRequest r,HttpServletResponse s)throws ServletException,IOException{
 r.setCharacterEncoding("UTF-8"); int id=id(r); String error=null; var anterior=new LinkedHashMap<>(datos); int contadorAnterior=siguiente;
 if("eliminar".equals(campo(r,"accion"))){datos.remove(id);}
 else {String n=campo(r,"nombre"),c=campo(r,"correo"),t=campo(r,"telefono"),p=campo(r,"cabello");
 if(n.isBlank()||!c.matches("[^\\s@]+@[^\\s@]+\\.[^\\s@]+")||t.isBlank()||!List.of("Ondulado","Rizado","Afro","Liso").contains(p))error="Completa los campos con datos válidos.";
 else if(datos.values().stream().anyMatch(x->x.id()!=id&&x.correo().equalsIgnoreCase(c)))error="El correo ya está registrado.";
 else if(id!=0&&!datos.containsKey(id))error="Cliente no encontrado.";
 else {int clave=id==0?siguiente++:id;datos.put(clave,new Cliente(clave,n,c,t,p));}}
 if(error!=null){r.setAttribute("error",error);doGet(r,s);return;}
 try {guardar();}catch(IOException ex){datos.clear();datos.putAll(anterior);siguiente=contadorAnterior;r.setAttribute("error","No se pudieron guardar los cambios.");doGet(r,s);return;}
 s.sendRedirect(r.getContextPath()+"/clientes?ok=1");
 }
}

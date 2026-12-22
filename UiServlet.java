package service.web;

import java.io.IOException;
import java.io.InputStream;
import javax.servlet.http.*;

public class UiServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
		resp.setContentType("text/html; charset=UTF-8");
		try (InputStream in = getClass().getResourceAsStream("/index.html")) {
			byte[] b = new byte[4096];
			for (int n; (n = in.read(b)) > 0;) resp.getOutputStream().write(b, 0, n);
		}
	}
}

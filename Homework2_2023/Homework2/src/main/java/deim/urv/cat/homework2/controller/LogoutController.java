package deim.urv.cat.homework2.controller;

import deim.urv.cat.homework2.model.UserSession;
import jakarta.inject.Inject;
import jakarta.mvc.Controller;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Context;
import jakarta.ws.rs.core.Response;
import java.net.URI;

@Path("Logout")
@Controller
public class LogoutController {

    @Inject
    private UserSession userSession;

    @Context
    private HttpServletRequest request;

    @GET
    public Response invalidate() {
        String baseUrl = request.getContextPath() + "/Web";
        userSession.logout();
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        return Response.seeOther(URI.create(baseUrl + "/prompts")).build();
    }
}

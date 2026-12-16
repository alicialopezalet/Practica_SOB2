package deim.urv.cat.homework2.controller;

import deim.urv.cat.homework2.model.CustomerDTO;
import deim.urv.cat.homework2.model.SignUpAttempts;
import deim.urv.cat.homework2.model.UserSession;
import deim.urv.cat.homework2.service.RepositoryService;
import jakarta.inject.Inject;
import jakarta.mvc.Controller;
import jakarta.mvc.Models;
import jakarta.mvc.UriRef;
import jakarta.mvc.security.CsrfProtected;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.ws.rs.FormParam;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.core.Context;
import jakarta.ws.rs.core.Response;
import java.net.URI;

@Controller
@Path("SignUp")
public class SignUpFormController {

    @Inject
    private RepositoryService repositoryService;

    @Inject
    private UserSession userSession;

    @Inject
    private SignUpAttempts attempts;

    @Inject
    private Models models;

    @Context
    private HttpServletRequest request;

    @GET
    public String showForm() {
        return "signup-form.jsp";
    }

    @POST
    @UriRef("sign-up")
    @CsrfProtected
    public Response signUp(
            @FormParam("name") String name,
            @FormParam("username") String username,
            @FormParam("email") String email,
            @FormParam("password") String password) {

        String baseUrl = request.getContextPath() + "/Web";
        models.put("name", name);
        models.put("username", username);
        models.put("email", email);

        if (attempts.hasExceededMaxAttempts()) {
            models.put("error", "Has superat el nombre màxim d'intents de registre. Torna-ho a provar més tard.");
            return Response.ok("signup-form.jsp").build();
        }

        if (name == null || name.isBlank() || username == null || username.isBlank()
                || email == null || email.isBlank() || password == null || password.isBlank()) {
            models.put("error", "Tots els camps són obligatoris.");
            attempts.increment();
            return Response.ok("signup-form.jsp").build();
        }

        int status = repositoryService.registerUser(name, username, email, password);
        if (status == 201) {
            attempts.reset();
            CustomerDTO user = repositoryService.authenticate(username, password);
            if (user != null) {
                userSession.login(user, username.trim(), password);
            }
            return Response.seeOther(URI.create(baseUrl + "/prompts")).build();
        } else if (status == 409) {
            attempts.increment();
            models.put("error", "Aquest nom d'usuari ja existeix. Tria'n un altre.");
            return Response.ok("signup-form.jsp").build();
        } else {
            attempts.increment();
            models.put("error", "No s'ha pogut completar el registre. Comprova les dades.");
            return Response.ok("signup-form.jsp").build();
        }
    }
}
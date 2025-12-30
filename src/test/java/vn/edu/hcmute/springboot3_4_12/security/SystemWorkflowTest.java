package vn.edu.hcmute.springboot3_4_12.security;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.mock.mockito.MockBean;
import org.springframework.security.test.context.support.WithMockUser;
import org.springframework.test.web.servlet.MockMvc;
import vn.edu.hcmute.springboot3_4_12.service.*;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.http.MediaType;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.redirectedUrl;

@SpringBootTest
@AutoConfigureMockMvc
public class SystemWorkflowTest {

    @Autowired
    private MockMvc mockMvc;

    // Mock services to avoid DB connection issues and focus on Security/Controller flow
    @MockBean private IUserService userService;
    @MockBean private ICategoryService categoryService;
    @MockBean private IProductService productService;
    @MockBean private ICartService cartService;
    @MockBean private IOrderService orderService;
    @MockBean private IVideoService videoService;
    @MockBean private IVendorService vendorService;
    @MockBean private IRatingService ratingService;
    @MockBean private IPostService postService;
    @MockBean private IEmailService emailService;
    
    // --- 1. GUEST WORKFLOW ---
    @Test
    public void testGuestAccess_Home() throws Exception {
        mockMvc.perform(get("/"))
                .andExpect(status().isOk());
    }

    @Test
    public void testGuestAccess_Products() throws Exception {
        when(productService.getAll(any(Pageable.class))).thenReturn(new PageImpl<>(java.util.Collections.emptyList()));
        mockMvc.perform(get("/products"))
                .andExpect(status().isOk());
    }

    @Test
    public void testGuestAccess_Admin_RedirectsToLogin() throws Exception {
        // Guest accessing protected page -> Redirect to login (requesting HTML)
        mockMvc.perform(get("/admin/users").accept(MediaType.TEXT_HTML))
                .andExpect(status().is3xxRedirection())
                .andExpect(redirectedUrl("http://localhost/login"));
    }

    // --- 2. CUSTOMER WORKFLOW ---
    @Test
    @WithMockUser(username = "customer", roles = {"CUSTOMER"})
    public void testCustomerAccess_Cart() throws Exception {
        mockMvc.perform(get("/cart"))
                .andExpect(status().isOk());
    }

    @Test
    @WithMockUser(username = "customer", roles = {"CUSTOMER"})
    public void testCustomerAccess_Admin_Forbidden() throws Exception {
        // Customer accessing Admin page -> 403 Forbidden
        mockMvc.perform(get("/admin/users"))
                .andExpect(status().isForbidden());
    }

    // --- 3. VENDOR WORKFLOW ---
    @Test
    @WithMockUser(username = "vendor", roles = {"VENDOR"})
    public void testVendorAccess_Dashboard() throws Exception {
        mockMvc.perform(get("/vendor/dashboard"))
                .andExpect(status().isOk());
    }

    @Test
    @WithMockUser(username = "vendor", roles = {"VENDOR"})
    public void testVendorAccess_Admin_Forbidden() throws Exception {
        mockMvc.perform(get("/admin/users"))
                .andExpect(status().isForbidden());
    }

    // --- 4. ADMIN WORKFLOW ---
    @Test
    @WithMockUser(username = "admin", roles = {"ADMIN"})
    public void testAdminAccess_UserManagement() throws Exception {
        mockMvc.perform(get("/admin/users"))
                .andExpect(status().isOk());
    }
}

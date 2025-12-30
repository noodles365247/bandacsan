package vn.edu.hcmute.springboot3_4_12.service;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import vn.edu.hcmute.springboot3_4_12.dto.OrderRequestDTO;
import vn.edu.hcmute.springboot3_4_12.entity.*;
import vn.edu.hcmute.springboot3_4_12.enums.PaymentMethod;
import vn.edu.hcmute.springboot3_4_12.repository.*;
import vn.edu.hcmute.springboot3_4_12.service.impl.OrderService;
import vn.edu.hcmute.springboot3_4_12.service.impl.RatingService;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
public class OrderFlowTest {

    @Mock
    private OrderRepository orderRepository;
    @Mock
    private UserRepository userRepository;
    @Mock
    private CartRepository cartRepository;
    @Mock
    private ProductRepository productRepository;
    @Mock
    private RatingRepository ratingRepository;

    @InjectMocks
    private OrderService orderService;

    @InjectMocks
    private RatingService ratingService;

    @Test
    public void testOrderFlow() {
        // 1. Setup User and Cart
        String username = "testuser";
        User user = new User();
        user.setId(1L);
        user.setUsername(username);

        Product product = new Product();
        product.setId(100L);
        product.setPrice(10000.0);
        product.setNameVi("Bánh đậu xanh");

        Cart cart = new Cart();
        cart.setUser(user);
        CartItem cartItem = new CartItem();
        cartItem.setProduct(product);
        cartItem.setQuantity(2);
        cart.setItems(new ArrayList<>(List.of(cartItem)));

        when(userRepository.findUserByUsername(username)).thenReturn(Optional.of(user));
        when(cartRepository.findByUser(user)).thenReturn(Optional.of(cart));
        when(orderRepository.save(any(Order.class))).thenAnswer(invocation -> {
            Order o = invocation.getArgument(0);
            o.setId(999L); // Simulate DB ID
            return o;
        });

        // 2. Create Order (Checkout)
        OrderRequestDTO request = new OrderRequestDTO();
        request.setRecipientName("Nguyen Van A");
        request.setPaymentMethod(PaymentMethod.COD);
        
        Order createdOrder = orderService.createOrder(username, request);

        assertNotNull(createdOrder);
        assertEquals(20000.0, createdOrder.getTotalAmount());
        assertEquals(OrderStatus.PENDING, createdOrder.getStatus());
        assertEquals(1, createdOrder.getOrderItems().size());
        
        // Verify Cart Cleared
        assertTrue(cart.getItems().isEmpty());
        assertEquals(0.0, cart.getTotalPrice());

        // 3. Update Status to DELIVERED
        when(orderRepository.findById(999L)).thenReturn(Optional.of(createdOrder));
        orderService.updateOrderStatus(999L, "DELIVERED", "admin");
        
        assertEquals(OrderStatus.DELIVERED, createdOrder.getStatus());

        // 4. Rate Product
        // Need to re-setup RatingService mocks because it's a separate InjectMocks but shares mocks
        // Since I can't easily share the same mock instance across two @InjectMocks in this simple setup without more config,
        // I will verify logic manually or use a separate test method. 
        // But here I'll try to manually wire for the flow test.
        
        RatingService manualRatingService = new RatingService(ratingRepository, userRepository, orderRepository, productRepository);
        
        when(productRepository.findById(100L)).thenReturn(Optional.of(product));
        when(ratingRepository.existsByUserAndProductAndOrder(user, product, createdOrder)).thenReturn(false);
        when(ratingRepository.save(any(Rating.class))).thenAnswer(invocation -> invocation.getArgument(0));

        Rating rating = manualRatingService.addRating(username, 999L, 100L, 5, "Ngon!");
        
        assertNotNull(rating);
        assertEquals(5, rating.getStars());
        assertEquals("Ngon!", rating.getComment());
        
        System.out.println("Test Passed: Order Flow -> Checkout -> Delivery -> Rating");
    }
}

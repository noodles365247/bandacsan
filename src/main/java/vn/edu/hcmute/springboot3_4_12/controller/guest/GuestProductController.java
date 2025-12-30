package vn.edu.hcmute.springboot3_4_12.controller.guest;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import vn.edu.hcmute.springboot3_4_12.dto.ProductResponseDTO;
import vn.edu.hcmute.springboot3_4_12.entity.Rating;
import vn.edu.hcmute.springboot3_4_12.service.IProductService;
import vn.edu.hcmute.springboot3_4_12.service.IRatingService;

import java.util.List;

@Controller
@RequestMapping("/products")
@RequiredArgsConstructor
public class GuestProductController {

    private final IProductService productService;
    private final IRatingService ratingService;

    @GetMapping
    public String list(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "12") int size,
            @RequestParam(defaultValue = "id") String sort,
            @RequestParam(defaultValue = "desc") String direction,
            Model model
    ) {
        Sort.Direction sortDirection = direction.equalsIgnoreCase("asc") ? Sort.Direction.ASC : Sort.Direction.DESC;
        Pageable pageable = PageRequest.of(page, size, Sort.by(sortDirection, sort));

        Page<ProductResponseDTO> productPage = productService.getAll(pageable);

        model.addAttribute("productPage", productPage);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", productPage.getTotalPages());
        model.addAttribute("sort", sort);
        model.addAttribute("direction", direction);

        return "common/product-list";
    }

    @GetMapping("/{id}")
    public String getProductDetail(@PathVariable("id") Long id, Model model) {
        try {
            // Using service to get DTO
            ProductResponseDTO product = productService.findById(id);
            if (product != null) {
                model.addAttribute("product", product);
                
                // Get ratings
                List<Rating> ratings = ratingService.getRatingsByProduct(id);
                model.addAttribute("ratings", ratings);
                
                // Calculate average rating
                if (!ratings.isEmpty()) {
                    double avg = ratings.stream().mapToInt(Rating::getStars).average().orElse(0.0);
                    model.addAttribute("averageRating", avg);
                    model.addAttribute("ratingCount", ratings.size());
                } else {
                    model.addAttribute("averageRating", 0.0);
                    model.addAttribute("ratingCount", 0);
                }
            } else {
                model.addAttribute("message", "Sản phẩm không tìm thấy!");
            }
        } catch (Exception e) {
            model.addAttribute("message", "Sản phẩm không tồn tại hoặc có lỗi xảy ra.");
            // Log error if needed
            e.printStackTrace();
        }
        return "common/product-detail";
    }
}

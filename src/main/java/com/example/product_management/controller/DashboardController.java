package com.example.product_management.controller;
import java.math.BigDecimal;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import jakarta.validation.Valid;
import org.springframework.validation.BindingResult;
import com.example.product_management.entity.Product;
import com.example.product_management.service.ProductService;
import org.springframework.data.domain.Sort;
import java.util.Map;
import java.util.HashMap; 
@Controller
@RequestMapping("/dashboard")
public class DashboardController {

    @Autowired
    private ProductService productService;

    @GetMapping
    public String showDashboard(Model model) {

        model.addAttribute("totalValue", productService.getTotalInventoryValue());
        model.addAttribute("averagePrice", productService.getAveragePrice());
        model.addAttribute("lowStockProducts", productService.getLowStockProducts(10));
        model.addAttribute("recentProducts", productService.getRecentProducts());

        List<String> categories = List.of("Electronics", "Clothing", "Books"); // adapt to your categories
        Map<String, Long> productsByCategory = new HashMap<>();
        for (String category : categories) {
            productsByCategory.put(category, productService.getProductCountByCategory(category));
        }
        model.addAttribute("productsByCategory", productsByCategory);

        return "dashboard";
    }
}
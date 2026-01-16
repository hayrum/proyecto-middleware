package com.example.inventory.service;

import com.example.inventory.model.Product;
import com.example.inventory.repository.ProductRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class ProductService {

    private final ProductRepository productRepository;

    public Product crearProducto(Product producto) {
        return productRepository.save(producto);
    }

    public Optional<Product> obtenerProducto(Long id) {
        return productRepository.findById(id);
    }

    public List<Product> obtenerTodos() {
        return productRepository.findAll();
    }

    public Product actualizarProducto(Long id, Product producto) {
        return productRepository.findById(id).map(p -> {
            p.setNombre(producto.getNombre());
            p.setCantidad(producto.getCantidad());
            p.setPrecio(producto.getPrecio());
            return productRepository.save(p);
        }).orElseThrow(() -> new RuntimeException("Producto no encontrado"));
    }

    public void eliminarProducto(Long id) {
        productRepository.deleteById(id);
    }
}
package com.example.demo.controller;

import java.util.List;

import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.example.demo.entity.Company;
import com.example.demo.repository.CompanyRepository;

@RestController
@RequestMapping("/company")

public class CompanyController {
    private final CompanyRepository companyRepository;

    public CompanyController(CompanyRepository companyRepository) {
        this.companyRepository = companyRepository;
    }

    // 🔹 GET ALL
    @GetMapping
    public List<Company> getAllCompanies() {
        return companyRepository.findAll();
    }

    // 🔹 GET BY ID
    @GetMapping("/{id}")
    public Company getCompanyById(@PathVariable Long id) {
        return companyRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Company not found"));
    }

    // 🔹 POST
    @PostMapping
    public Company createCompany(@RequestBody Company company) {
        return companyRepository.save(company);
    }

    // 🔹 PUT
    @PutMapping("/{id}")
    public Company updateCompany(@PathVariable Long id, @RequestBody Company company) {
        Company existing = companyRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Company not found"));

        existing.setCodigoCompany(company.getCodigoCompany());
        existing.setNameCompany(company.getNameCompany());
        existing.setDescriptionCompany(company.getDescriptionCompany());

        return companyRepository.save(existing);
    }

    // 🔹 DELETE
    @DeleteMapping("/{id}")
    public void deleteCompany(@PathVariable Long id) {
        companyRepository.deleteById(id);
    }

    // 🔹 GET BY CODIGO 
    @GetMapping("/by-code/{codigo}")
    public Company getByCodigo(@PathVariable String codigo) {
        return companyRepository.findByCodigoCompany(codigo)
                .orElseThrow(() -> new RuntimeException("Company not found"));
    }

}


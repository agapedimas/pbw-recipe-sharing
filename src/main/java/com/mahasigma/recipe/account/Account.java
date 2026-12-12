package com.mahasigma.recipe.account;

import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;
import lombok.Data;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

import java.util.Base64;

import jakarta.validation.constraints.Email;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Account {
    // @NotNull(message = "Id cannot be null")
    private int id;

    @NotBlank(message = "Name is required")
    private String name;

    @NotBlank(message = "Password is required")
    @Size(min = 8, max = 60, message = "Password must be between 8-60 characters")
    private String password;

    @NotBlank(message = "Username is required")
    private String username;

    @Email(message = "Must be a valid email address")
    @NotBlank(message = "Email is required")
    private String email;

    @NotBlank (message = "Phone number is required")
    private String phone;
    
    private String bio;
    
    private byte[] picture;

    private String role;

    public String getPictureBase64() {
        return picture == null || picture.length == 0
                ? null
                : Base64.getEncoder().encodeToString(picture);
    }
}

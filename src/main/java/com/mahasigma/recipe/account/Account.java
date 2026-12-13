package com.mahasigma.recipe.account;

import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;
import lombok.Data;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import jakarta.validation.constraints.Email;

import java.util.Base64;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Account {

    private int id;

    @NotBlank(message = "Name is required")
    @Size(max = 255, message = "Name must be at most 255 characters")
    private String name;

    @NotBlank(message = "Username is required")
    @Pattern(regexp = "^(?![0-9])(?!.*\\s)[A-Za-z0-9._]{8,255}$", message = "Username must be 8-255 characters, start with no leading numbers, and contain only letters, numbers, dots, or underscores without any spaces")
    private String username;

    @Email(message = "Must be a valid email address")
    @NotBlank(message = "Email is required")
    @Size(max = 255, message = "Email must be at most 255 characters")
    private String email;

    @NotBlank(message = "Password is required")
    @Pattern(regexp = "^(?=.*[A-Za-z])(?=.*\\d)(?!.*\\s).{8,60}$", message = "Password must be 8-60 characters, include at least one letter and one number, and contain no spaces")
    private String password;

    @NotBlank(message = "Phone number is required")
    @Pattern(regexp = "^[0-9]{7,15}$", message = "Phone number must contain digits only (7 to 15 digits)")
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

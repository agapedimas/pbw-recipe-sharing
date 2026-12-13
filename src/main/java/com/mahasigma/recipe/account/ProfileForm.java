package com.mahasigma.recipe.account;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
public class ProfileForm {
    @NotBlank(message = "Name is required")
    @Size(max = 255, message = "Name must be at most 255 characters")
    private String name;

    @NotBlank(message = "Username is required")
    @Pattern(regexp = "^(?![0-9])(?!.*\\s)[A-Za-z0-9._]{8,255}$", message = "Username must be 8-255 characters, start with no leading numbers, and contain only letters, numbers, dots, or underscores without any spaces")
    private String username;

    @NotBlank(message = "Email is required")
    @Email(message = "Must be a valid email address")
    @Size(max = 255, message = "Email must be at most 255 characters")
    private String email;

    @NotBlank(message = "Phone number is required")
    @Pattern(regexp = "^[0-9]{7,15}$", message = "Phone number must contain digits only (7 to 15 digits)")
    private String phone;

    private String bio;

    public ProfileForm(Account account) {
        this.name = account.getName();
        this.username = account.getUsername();
        this.email = account.getEmail();
        this.phone = account.getPhone();
        this.bio = account.getBio();
    }
}

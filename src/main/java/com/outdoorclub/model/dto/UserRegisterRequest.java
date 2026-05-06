package com.outdoorclub.model.dto;

import io.swagger.v3.oas.annotations.media.Schema;

/**
 * 用户注册请求
 */
@Schema(description = "用户注册请求", example = "{\"email\": \"test@qq.com\", \"password\": \"123456\"}")
public class UserRegisterRequest {

    @Schema(description = "邮箱/账号", example = "test@qq.com", required = true)
    private String email;

    @Schema(description = "密码", example = "123456", required = true)
    private String password;

    // 兼容旧版字段
    @Schema(hidden = true)
    private String userAccount;

    @Schema(hidden = true)
    private String userPassword;

    public String getEmail() {
        if (email != null && !email.isEmpty()) {
            return email;
        }
        return userAccount;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        if (password != null && !password.isEmpty()) {
            return password;
        }
        return userPassword;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getUserAccount() {
        return userAccount;
    }

    public void setUserAccount(String userAccount) {
        this.userAccount = userAccount;
    }

    public String getUserPassword() {
        return userPassword;
    }

    public void setUserPassword(String userPassword) {
        this.userPassword = userPassword;
    }
}

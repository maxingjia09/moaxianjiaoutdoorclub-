package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.dto.UserLoginRequest;
import com.outdoorclub.model.dto.UserRegisterRequest;
import com.outdoorclub.model.entity.User;
import com.outdoorclub.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 用户控制器
 */
@RestController
@RequestMapping("/user")
@Tag(name = "用户管理", description = "用户相关接口")
public class UserController {

    @Resource
    private UserService userService;

    /**
     * 获取所有用户列表
     */
    @Operation(summary = "获取所有用户列表")
    @GetMapping("/list")
    public List<User> getAllUsers() {
        return userService.list();
    }

    /**
     * 根据ID获取用户详情
     */
    @Operation(summary = "根据ID获取用户详情")
    @GetMapping("/detail/{id}")
    public User getUserById(
            @Parameter(description = "用户ID", example = "1", required = true)
            @PathVariable Long id) {
        return userService.getById(id);
    }

    /**
     * 根据账号查询用户
     */
    @Operation(summary = "根据账号查询用户")
    @GetMapping("/detail/account/{userAccount}")
    public User getUserByAccount(
            @Parameter(description = "用户账号", example = "test@qq.com", required = true)
            @PathVariable String userAccount) {
        return userService.getUserByAccount(userAccount);
    }

    /**
     * 用户注册
     */
    @Operation(summary = "用户注册")
    @PostMapping("/register")
    public Map<String, Object> register(@RequestBody UserRegisterRequest request) {
        Map<String, Object> result = new HashMap<>();

        if (request.getEmail() == null || request.getPassword() == null) {
            result.put("code", 400);
            result.put("message", "账号/邮箱和密码不能为空");
            return result;
        }

        try {
            User user = userService.register(request.getEmail(), request.getPassword());
            result.put("code", 200);
            result.put("message", "注册成功");
            // 返回数据时把userAccount映射为email，方便前端使用
            Map<String, Object> userData = new HashMap<>();
            userData.put("id", user.getId());
            userData.put("email", user.getUserAccount()); // 映射为email
            userData.put("username", user.getUserName());
            userData.put("userRole", user.getUserRole());
            result.put("data", userData);
        } catch (Exception e) {
            result.put("code", 500);
            result.put("message", e.getMessage());
        }
        return result;
    }

    /**
     * 用户登录
     */
    @Operation(summary = "用户登录")
    @PostMapping("/login")
    public Map<String, Object> login(@RequestBody UserLoginRequest request) {
        Map<String, Object> result = new HashMap<>();

        if (request.getEmail() == null || request.getPassword() == null) {
            result.put("code", 400);
            result.put("message", "账号/邮箱和密码不能为空");
            return result;
        }

        try {
            User user = userService.login(request.getEmail(), request.getPassword());
            result.put("code", 200);
            result.put("message", "登录成功");
            // 返回数据时把userAccount映射为email，方便前端使用
            Map<String, Object> userData = new HashMap<>();
            userData.put("id", user.getId());
            userData.put("email", user.getUserAccount()); // 映射为email
            userData.put("username", user.getUserName());
            userData.put("userRole", user.getUserRole());
            result.put("data", userData);
        } catch (Exception e) {
            result.put("code", 500);
            result.put("message", e.getMessage());
        }
        return result;
    }

    /**
     * 创建用户
     */
    @Operation(summary = "创建用户")
    @PostMapping("/add")
    public boolean addUser(@RequestBody User user) {
        return userService.save(user);
    }

    /**
     * 更新用户
     */
    @Operation(summary = "更新用户")
    @PutMapping("/update/{id}")
    public boolean updateUser(
            @Parameter(description = "用户ID", example = "1", required = true)
            @PathVariable Long id,
            @RequestBody User user) {
        user.setId(id);
        return userService.updateById(user);
    }

    /**
     * 删除用户
     */
    @Operation(summary = "删除用户")
    @DeleteMapping("/delete/{id}")
    public boolean deleteUser(
            @Parameter(description = "用户ID", example = "1", required = true)
            @PathVariable Long id) {
        return userService.removeById(id);
    }

    /**
     * 批量删除用户
     */
    @Operation(summary = "批量删除用户")
    @DeleteMapping("/delete/batch")
    public boolean deleteUsers(@RequestBody List<Long> ids) {
        return userService.removeByIds(ids);
    }
}

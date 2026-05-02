package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.entity.User;
import com.outdoorclub.service.UserService;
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
public class UserController {

    @Resource
    private UserService userService;

    /**
     * 获取所有用户列表
     */
    @GetMapping("/list")
    public List<User> getAllUsers() {
        return userService.list();
    }

    /**
     * 根据ID获取用户详情
     */
    @GetMapping("/detail/{id}")
    public User getUserById(@PathVariable Long id) {
        return userService.getById(id);
    }

    /**
     * 根据用户名查询用户
     */
    @GetMapping("/detail/username/{username}")
    public User getUserByUsername(@PathVariable String username) {
        return userService.getUserByUsername(username);
    }

    /**
     * 用户注册
     */
    @PostMapping("/register")
    public Map<String, Object> register(@RequestBody Map<String, String> params) {
        Map<String, Object> result = new HashMap<>();
        String username = params.get("username");
        String password = params.get("password");

        if (username == null || password == null) {
            result.put("code", 400);
            result.put("message", "用户名和密码不能为空");
            return result;
        }

        try {
            User user = userService.register(username, password);
            result.put("code", 200);
            result.put("message", "注册成功");
            result.put("data", user);
        } catch (Exception e) {
            result.put("code", 500);
            result.put("message", e.getMessage());
        }
        return result;
    }

    /**
     * 用户登录
     */
    @PostMapping("/login")
    public Map<String, Object> login(@RequestBody Map<String, String> params) {
        Map<String, Object> result = new HashMap<>();
        String username = params.get("username");
        String password = params.get("password");

        if (username == null || password == null) {
            result.put("code", 400);
            result.put("message", "用户名和密码不能为空");
            return result;
        }

        try {
            User user = userService.login(username, password);
            result.put("code", 200);
            result.put("message", "登录成功");
            result.put("data", user);
        } catch (Exception e) {
            result.put("code", 500);
            result.put("message", e.getMessage());
        }
        return result;
    }

    /**
     * 创建用户
     */
    @PostMapping("/add")
    public boolean addUser(@RequestBody User user) {
        return userService.save(user);
    }

    /**
     * 更新用户
     */
    @PutMapping("/update/{id}")
    public boolean updateUser(@PathVariable Long id, @RequestBody User user) {
        user.setId(id);
        return userService.updateById(user);
    }

    /**
     * 删除用户
     */
    @DeleteMapping("/delete/{id}")
    public boolean deleteUser(@PathVariable Long id) {
        return userService.removeById(id);
    }

    /**
     * 批量删除用户
     */
    @DeleteMapping("/delete/batch")
    public boolean deleteUsers(@RequestBody List<Long> ids) {
        return userService.removeByIds(ids);
    }
}

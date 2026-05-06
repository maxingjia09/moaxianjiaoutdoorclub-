package com.outdoorclub.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.outdoorclub.mapper.UserMapper;
import com.outdoorclub.model.entity.User;
import com.outdoorclub.service.UserService;
import org.springframework.stereotype.Service;
import org.springframework.util.DigestUtils;

import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;

/**
 * 用户服务实现类
 */
@Service
public class UserServiceImpl extends ServiceImpl<UserMapper, User> implements UserService {

    @Override
    public User register(String userAccount, String userPassword) {
        // 检查账号是否已存在
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("userAccount", userAccount);
        User existUser = getOne(queryWrapper);
        if (existUser != null) {
            throw new RuntimeException("账号已存在");
        }

        // 加密密码
        String encryptedPassword = DigestUtils.md5DigestAsHex(userPassword.getBytes(StandardCharsets.UTF_8));

        // 创建用户
        User user = new User();
        user.setUserAccount(userAccount);
        user.setUserPassword(encryptedPassword);
        user.setUserName(userAccount); // 默认昵称为账号
        user.setUserRole("user"); // 默认角色
        user.setCreateTime(LocalDateTime.now());
        user.setUpdateTime(LocalDateTime.now());
        user.setIsDelete(0);
        save(user);
        return user;
    }

    @Override
    public User login(String userAccount, String userPassword) {
        // 查询用户
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("userAccount", userAccount);
        User user = getOne(queryWrapper);

        if (user == null) {
            throw new RuntimeException("账号不存在");
        }

        // 验证密码
        String encryptedPassword = DigestUtils.md5DigestAsHex(userPassword.getBytes(StandardCharsets.UTF_8));
        if (!encryptedPassword.equals(user.getUserPassword())) {
            throw new RuntimeException("密码错误");
        }

        return user;
    }

    @Override
    public User getUserByAccount(String userAccount) {
        QueryWrapper<User> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("userAccount", userAccount);
        return getOne(queryWrapper);
    }
}

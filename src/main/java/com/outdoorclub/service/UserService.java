package com.outdoorclub.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.outdoorclub.model.entity.User;

/**
 * 用户服务接口
 */
public interface UserService extends IService<User> {

    /**
     * 用户注册
     */
    User register(String userAccount, String userPassword);

    /**
     * 用户登录
     */
    User login(String userAccount, String userPassword);

    /**
     * 根据账号查询用户
     */
    User getUserByAccount(String userAccount);
}

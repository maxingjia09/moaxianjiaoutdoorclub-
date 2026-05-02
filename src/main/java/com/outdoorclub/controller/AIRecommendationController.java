package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.entity.Airecommendations;
import com.outdoorclub.service.AirecommendationsService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * AI推荐记录控制器
 */
@RestController
@RequestMapping("/ai-recommendation")
public class AIRecommendationController {

    @Resource
    private AirecommendationsService airecommendationsService;

    /**
     * 获取所有AI推荐记录列表
     */
    @GetMapping("/list")
    public List<Airecommendations> getAllRecommendations() {
        return airecommendationsService.list();
    }

    /**
     * 根据用户ID获取推荐记录列表
     */
    @GetMapping("/list/user/{userId}")
    public List<Airecommendations> getRecommendationsByUserId(@PathVariable Long userId) {
        QueryWrapper<Airecommendations> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("userid", userId);
        return airecommendationsService.list(queryWrapper);
    }

    /**
     * 根据推荐类型获取推荐记录
     */
    @GetMapping("/list/type/{type}")
    public List<Airecommendations> getRecommendationsByType(@PathVariable String type) {
        QueryWrapper<Airecommendations> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("recommendationtype", type);
        return airecommendationsService.list(queryWrapper);
    }

    /**
     * 根据ID获取推荐记录详情
     */
    @GetMapping("/detail/{id}")
    public Airecommendations getRecommendationById(@PathVariable Integer id) {
        return airecommendationsService.getById(id);
    }

    /**
     * 创建AI推荐记录
     */
    @PostMapping("/add")
    public boolean createRecommendation(@RequestBody Airecommendations airecommendations) {
        return airecommendationsService.save(airecommendations);
    }

    /**
     * 更新AI推荐记录
     */
    @PutMapping("/update/{id}")
    public boolean updateRecommendation(@PathVariable Integer id, @RequestBody Airecommendations airecommendations) {
        airecommendations.setId(id);
        return airecommendationsService.updateById(airecommendations);
    }

    /**
     * 删除AI推荐记录
     */
    @DeleteMapping("/delete/{id}")
    public boolean deleteRecommendation(@PathVariable Integer id) {
        return airecommendationsService.removeById(id);
    }

    /**
     * 批量删除AI推荐记录
     */
    @DeleteMapping("/delete/batch")
    public boolean deleteRecommendations(@RequestBody List<Integer> ids) {
        return airecommendationsService.removeByIds(ids);
    }
}

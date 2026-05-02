package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.entity.Clubroutes;
import com.outdoorclub.service.ClubroutesService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 俱乐部路线控制器
 */
@RestController
@RequestMapping("/club-route")
public class ClubRouteController {

    @Resource
    private ClubroutesService clubroutesService;

    /**
     * 获取所有路线列表
     */
    @GetMapping("/list")
    public List<Clubroutes> getAllRoutes() {
        return clubroutesService.list();
    }

    /**
     * 根据俱乐部ID获取路线列表
     */
    @GetMapping("/list/{clubId}")
    public List<Clubroutes> getRoutesByClubId(@PathVariable Integer clubId) {
        QueryWrapper<Clubroutes> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("clubid", clubId);
        return clubroutesService.list(queryWrapper);
    }

    /**
     * 根据ID获取路线详情
     */
    @GetMapping("/detail/{id}")
    public Clubroutes getRouteById(@PathVariable Integer id) {
        return clubroutesService.getById(id);
    }

    /**
     * 创建路线
     */
    @PostMapping("/add")
    public boolean createRoute(@RequestBody Clubroutes clubroutes) {
        return clubroutesService.save(clubroutes);
    }

    /**
     * 更新路线
     */
    @PutMapping("/update/{id}")
    public boolean updateRoute(@PathVariable Integer id, @RequestBody Clubroutes clubroutes) {
        clubroutes.setId(id);
        return clubroutesService.updateById(clubroutes);
    }

    /**
     * 删除路线
     */
    @DeleteMapping("/delete/{id}")
    public boolean deleteRoute(@PathVariable Integer id) {
        return clubroutesService.removeById(id);
    }

    /**
     * 批量删除路线
     */
    @DeleteMapping("/delete/batch")
    public boolean deleteRoutes(@RequestBody List<Integer> ids) {
        return clubroutesService.removeByIds(ids);
    }
}

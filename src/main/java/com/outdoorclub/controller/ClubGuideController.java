package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.entity.Clubguides;
import com.outdoorclub.service.ClubguidesService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 俱乐部向导控制器
 */
@RestController
@RequestMapping("/club-guide")
public class ClubGuideController {

    @Resource
    private ClubguidesService clubguidesService;

    /**
     * 获取所有向导列表
     */
    @GetMapping("/list")
    public List<Clubguides> getAllGuides() {
        return clubguidesService.list();
    }

    /**
     * 根据俱乐部ID获取向导列表
     */
    @GetMapping("/list/{clubId}")
    public List<Clubguides> getGuidesByClubId(@PathVariable Integer clubId) {
        QueryWrapper<Clubguides> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("clubid", clubId);
        return clubguidesService.list(queryWrapper);
    }

    /**
     * 根据ID获取向导详情
     */
    @GetMapping("/detail/{id}")
    public Clubguides getGuideById(@PathVariable Integer id) {
        return clubguidesService.getById(id);
    }

    /**
     * 创建向导
     */
    @PostMapping("/add")
    public boolean createGuide(@RequestBody Clubguides clubguides) {
        return clubguidesService.save(clubguides);
    }

    /**
     * 更新向导
     */
    @PutMapping("/update/{id}")
    public boolean updateGuide(@PathVariable Integer id, @RequestBody Clubguides clubguides) {
        clubguides.setId(id);
        return clubguidesService.updateById(clubguides);
    }

    /**
     * 删除向导
     */
    @DeleteMapping("/delete/{id}")
    public boolean deleteGuide(@PathVariable Integer id) {
        return clubguidesService.removeById(id);
    }

    /**
     * 批量删除向导
     */
    @DeleteMapping("/delete/batch")
    public boolean deleteGuides(@RequestBody List<Integer> ids) {
        return clubguidesService.removeByIds(ids);
    }
}

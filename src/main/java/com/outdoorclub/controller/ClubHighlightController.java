package com.outdoorclub.controller;

import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.outdoorclub.model.entity.Clubhighlights;
import com.outdoorclub.service.ClubhighlightsService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

/**
 * 俱乐部优势控制器
 */
@RestController
@RequestMapping("/club-highlight")
public class ClubHighlightController {

    @Resource
    private ClubhighlightsService clubhighlightsService;

    /**
     * 获取所有优势列表
     */
    @GetMapping("/list")
    public List<Clubhighlights> getAllHighlights() {
        return clubhighlightsService.list();
    }

    /**
     * 根据俱乐部ID获取优势列表
     */
    @GetMapping("/list/{clubId}")
    public List<Clubhighlights> getHighlightsByClubId(@PathVariable Integer clubId) {
        QueryWrapper<Clubhighlights> queryWrapper = new QueryWrapper<>();
        queryWrapper.eq("clubid", clubId);
        return clubhighlightsService.list(queryWrapper);
    }

    /**
     * 根据ID获取优势详情
     */
    @GetMapping("/detail/{id}")
    public Clubhighlights getHighlightById(@PathVariable Integer id) {
        return clubhighlightsService.getById(id);
    }

    /**
     * 创建优势
     */
    @PostMapping("/add")
    public boolean createHighlight(@RequestBody Clubhighlights clubhighlights) {
        return clubhighlightsService.save(clubhighlights);
    }

    /**
     * 更新优势
     */
    @PutMapping("/update/{id}")
    public boolean updateHighlight(@PathVariable Integer id, @RequestBody Clubhighlights clubhighlights) {
        clubhighlights.setId(id);
        return clubhighlightsService.updateById(clubhighlights);
    }

    /**
     * 删除优势
     */
    @DeleteMapping("/delete/{id}")
    public boolean deleteHighlight(@PathVariable Integer id) {
        return clubhighlightsService.removeById(id);
    }

    /**
     * 批量删除优势
     */
    @DeleteMapping("/delete/batch")
    public boolean deleteHighlights(@RequestBody List<Integer> ids) {
        return clubhighlightsService.removeByIds(ids);
    }
}

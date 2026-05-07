package com.outdoorclub.controller;

import com.outdoorclub.model.entity.Clubs;
import com.outdoorclub.service.ClubsService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 俱乐部控制器 - 使用MyBatis Plus生成的Service
 */
@RestController
@RequestMapping("/clubs")
@Tag(name = "俱乐部管理(MP)", description = "俱乐部增删改查接口(MyBatis Plus)")
public class ClubsController {

    @Autowired
    private ClubsService clubsService;

    @Operation(summary = "获取所有俱乐部列表")
    @GetMapping("/list")
    public List<Clubs> getAllClubs() {
        return clubsService.list();
    }

    @Operation(summary = "根据ID获取俱乐部详情")
    @GetMapping("/detail/{id}")
    public Clubs getClubById(
            @Parameter(description = "俱乐部ID") @PathVariable Integer id) {
        return clubsService.getById(id);
    }

    @Operation(summary = "新增俱乐部")
    @PostMapping("/add")
    public Map<String, Object> createClub(@RequestBody Clubs club) {
        Map<String, Object> result = new HashMap<>();
        boolean saved = clubsService.save(club);
        if (saved) {
            result.put("code", 200);
            result.put("message", "创建成功");
            result.put("data", club);
        } else {
            result.put("code", 500);
            result.put("message", "创建失败");
        }
        return result;
    }

    @Operation(summary = "更新俱乐部")
    @PutMapping("/update/{id}")
    public Map<String, Object> updateClub(
            @Parameter(description = "俱乐部ID") @PathVariable Integer id,
            @RequestBody Clubs club) {
        Map<String, Object> result = new HashMap<>();
        club.setId(id);
        boolean updated = clubsService.updateById(club);
        if (updated) {
            result.put("code", 200);
            result.put("message", "更新成功");
            result.put("data", clubsService.getById(id));
        } else {
            result.put("code", 500);
            result.put("message", "更新失败");
        }
        return result;
    }

    @Operation(summary = "删除俱乐部")
    @DeleteMapping("/delete/{id}")
    public Map<String, Object> deleteClub(
            @Parameter(description = "俱乐部ID") @PathVariable Integer id) {
        Map<String, Object> result = new HashMap<>();
        boolean removed = clubsService.removeById(id);
        if (removed) {
            result.put("code", 200);
            result.put("message", "删除成功");
        } else {
            result.put("code", 500);
            result.put("message", "删除失败");
        }
        return result;
    }

    @Operation(summary = "根据状态获取俱乐部列表")
    @GetMapping("/listByStatus")
    public List<Clubs> getClubsByStatus(
            @Parameter(description = "状态：active/inactive") @RequestParam String status) {
        return clubsService.lambdaQuery()
                .eq(Clubs::getStatus, status)
                .list();
    }
}

package com.outdoorclub.controller;

import com.outdoorclub.model.dto.ClubDTO;
import com.outdoorclub.model.vo.ClubVO;
import com.outdoorclub.service.ClubService;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@RestController
@RequestMapping("/club")
public class ClubController {

    @Resource
    private ClubService clubService;

    @GetMapping("/list")
    public List<ClubVO> getAllClubs() {
        return clubService.getAllClubs();
    }

    @GetMapping("/detail/{id}")
    public ClubVO getClubById(@PathVariable Long id) {
        return clubService.getClubById(id);
    }

    @PostMapping("/add")
    public ClubVO createClub(@RequestBody ClubDTO clubDTO) {
        return clubService.createClub(clubDTO);
    }

    @PutMapping("/update/{id}")
    public ClubVO updateClub(@PathVariable Long id, @RequestBody ClubDTO clubDTO) {
        return clubService.updateClub(id, clubDTO);
    }

    @DeleteMapping("/delete/{id}")
    public void deleteClub(@PathVariable Long id) {
        clubService.deleteClub(id);
    }

}

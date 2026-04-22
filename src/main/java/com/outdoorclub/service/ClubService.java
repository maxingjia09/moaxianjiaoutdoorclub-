package com.outdoorclub.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.outdoorclub.model.entity.Club;
import com.outdoorclub.model.dto.ClubDTO;
import com.outdoorclub.model.vo.ClubVO;

import java.util.List;

public interface ClubService extends IService<Club> {

    ClubVO getClubById(Long id);
    List<ClubVO> getAllClubs();
    ClubVO createClub(ClubDTO clubDTO);
    ClubVO updateClub(Long id, ClubDTO clubDTO);
    void deleteClub(Long id);

}

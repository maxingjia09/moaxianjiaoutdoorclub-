package com.outdoorclub.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.outdoorclub.mapper.ClubMapper;
import com.outdoorclub.mapper.ClubHighlightMapper;
import com.outdoorclub.mapper.GuideMapper;
import com.outdoorclub.mapper.ReviewMapper;
import com.outdoorclub.mapper.RouteMapper;
import com.outdoorclub.model.entity.Club;
import com.outdoorclub.model.entity.ClubHighlight;
import com.outdoorclub.model.entity.Guide;
import com.outdoorclub.model.entity.Review;
import com.outdoorclub.model.entity.Route;
import com.outdoorclub.model.dto.ClubDTO;
import com.outdoorclub.model.vo.ClubVO;
import com.outdoorclub.model.vo.GuideVO;
import com.outdoorclub.model.vo.ReviewVO;
import com.outdoorclub.model.vo.RouteVO;
import com.outdoorclub.service.ClubService;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.ArrayList;
import java.util.List;

@Service
public class ClubServiceImpl extends ServiceImpl<ClubMapper, Club> implements ClubService {

    @Resource
    private ClubHighlightMapper clubHighlightMapper;
    @Resource
    private RouteMapper routeMapper;
    @Resource
    private GuideMapper guideMapper;
    @Resource
    private ReviewMapper reviewMapper;

    @Override
    public ClubVO getClubById(Long id) {
        Club club = getById(id);
        if (club == null) {
            return null;
        }
        return convertToVO(club);
    }

    @Override
    public List<ClubVO> getAllClubs() {
        List<Club> clubs = list();
        List<ClubVO> clubVOs = new ArrayList<>();
        for (Club club : clubs) {
            clubVOs.add(convertToVO(club));
        }
        return clubVOs;
    }

    @Override
    public ClubVO createClub(ClubDTO clubDTO) {
        Club club = new Club();
        BeanUtils.copyProperties(clubDTO, club);
        save(club);
        return convertToVO(club);
    }

    @Override
    public ClubVO updateClub(Long id, ClubDTO clubDTO) {
        Club club = getById(id);
        if (club == null) {
            return null;
        }
        BeanUtils.copyProperties(clubDTO, club);
        updateById(club);
        return convertToVO(club);
    }

    @Override
    public void deleteClub(Long id) {
        removeById(id);
    }

    private ClubVO convertToVO(Club club) {
        ClubVO clubVO = new ClubVO();
        BeanUtils.copyProperties(club, clubVO);

        // 处理亮点
        List<ClubHighlight> highlights = clubHighlightMapper.selectByClubId(club.getId());
        List<String> highlightContents = new ArrayList<>();
        for (ClubHighlight highlight : highlights) {
            highlightContents.add(highlight.getContent());
        }
        clubVO.setHighlights(highlightContents);

        // 处理路线
        List<Route> routes = routeMapper.selectByClubId(club.getId());
        List<RouteVO> routeVOs = new ArrayList<>();
        for (Route route : routes) {
            RouteVO routeVO = new RouteVO();
            BeanUtils.copyProperties(route, routeVO);
            routeVOs.add(routeVO);
        }
        clubVO.setRoutes(routeVOs);

        // 处理向导
        List<Guide> guides = guideMapper.selectByClubId(club.getId());
        List<GuideVO> guideVOs = new ArrayList<>();
        for (Guide guide : guides) {
            GuideVO guideVO = new GuideVO();
            BeanUtils.copyProperties(guide, guideVO);
            guideVOs.add(guideVO);
        }
        clubVO.setGoldGuides(guideVOs);

        // 处理评论
        List<Review> reviews = reviewMapper.selectByTargetIdAndType(club.getId(), "club");
        List<ReviewVO> reviewVOs = new ArrayList<>();
        for (Review review : reviews) {
            ReviewVO reviewVO = new ReviewVO();
            BeanUtils.copyProperties(review, reviewVO);
            reviewVOs.add(reviewVO);
        }
        clubVO.setReviews(reviewVOs);

        return clubVO;
    }

}
